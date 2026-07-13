From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-frog: Only supports English and produces error about language manager
Date: Mon, 13 Jul 2026 20:35:38 +0000
Message-ID: <541596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541596
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gnome-frog` emits the following error message on startup and each time the languages list is accessed:

```
2026-07-13 22:34:01.491 | DEBUG    | frog.language_manager:get_downloaded_codes:234 - Cache downloaded codes: ['eng']
Error in capture: Client.capture() takes 2 positional arguments but 4 were given
Traceback (most recent call last):
  File "/nix/store/x6y9kbib6c0579q8mp5l0gvph9f4mwkr-python3.14-posthog-7.11.0/lib/python3.14/site-packages/posthog/client.py", line 138, in wrapper
    return func(self, *args, **kwargs)
TypeError: Client.capture() takes 2 positional arguments but 4 were given
```

Only English is available in the languages list, and the languages section of the application’s settings is empty.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/541596
