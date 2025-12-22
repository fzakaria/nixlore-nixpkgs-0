From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: tests: Improve Selenium clickthrough test
Date: Mon, 22 Dec 2025 20:51:21 +0000
Message-ID: <455341.c3684114701@nixpkgs.nixlore.dev>
In-Reply-To: <455341@nixpkgs.nixlore.dev>
References: <455341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455341#issuecomment-3684114701
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it has failed for me once
```
error: Cannot build '/nix/store/9ljzhn5rm0hda2djjibjscwzwadqx3my-vm-test-run-prometheus-ui.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/zgm5k2174q8kx1dbgjlxibmj5zdkn4sz-vm-test-run-prometheus-ui
       Last 25 log lines:
       > browser #   File "/nix/store/j85n0rqvxh62i5c4741qq16h1vcj5g89-python3-3.13.9-env/lib/python3.13/site-packages/selenium/webdriver/remote/errorhandler.py", line 232, in check_response
       > browser #     raise exception_class(message, screen, stacktrace)
       > browser # selenium.common.exceptions.NoSuchElementException: Message: Unable to locate element: .mantine-Accordion-chevron; For documentation on this error, please visit: https://www.selenium.dev/documentation/webdriver/troubleshooting/errors#no-such-element-exception
       > browser # Stacktrace:
       > browser # RemoteError@chrome://remote/content/shared/RemoteError.sys.mjs:8:8
       > browser # WebDriverError@chrome://remote/content/shared/webdriver/Errors.sys.mjs:202:5
       > browser # NoSuchElementError@chrome://remote/content/shared/webdriver/Errors.sys.mjs:555:5
       > browser # dom.find/</<@chrome://remote/content/shared/DOM.sys.mjs:136:16
       > browser #
       > browser: output:
       > !!! Traceback (most recent call last):
       > !!!   File "<string>", line 11, in <module>
       > !!!     browser.succeed("PYTHONUNBUFFERED=1 prometheus-selenium-script")
       > !!!
       > !!! RequestedAssertionFailed: command `PYTHONUNBUFFERED=1 prometheus-selenium-script` failed (exit code 1)
       > cleanup
       > kill machine (pid 37)
```
but probably because my computer is under heavy load

edit: it passed second time
