From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.amqtt: unstable-2022-05-29 -> 0.11.3
Date: Tue, 13 Jan 2026 07:59:17 +0000
Message-ID: <479604.c3742639277@nixpkgs.nixlore.dev>
In-Reply-To: <479604@nixpkgs.nixlore.dev>
References: <479604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479604#issuecomment-3742639277
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 479604`
Commit: `870bf39171c03e6c8af1a82458fc675349d4c591`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python313Packages.volvooncall
- python313Packages.volvooncall.dist
- python314Packages.amqtt
- python314Packages.amqtt.dist
- python314Packages.roombapy
- python314Packages.roombapy.dist
- python314Packages.volvooncall
- python314Packages.volvooncall.dist

  :white_check_mark: 5 packages built:

- home-assistant-component-tests.roomba
- python313Packages.amqtt
- python313Packages.amqtt.dist
- python313Packages.roombapy
- python313Packages.roombapy.dist

---

Error logs: `x86_64-linux`

python313Packages.volvooncall
<pre>_____________________ ERROR collecting volvooncall/mqtt.py _____________________
ImportError while importing test module &#x27;/build/source/volvooncall/mqtt.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
volvooncall/mqtt.py:14: in &lt;module&gt;
    from amqtt.client import ClientException, ConnectException, MQTTClient
E   ImportError: cannot import name &#x27;ClientException&#x27; from &#x27;amqtt.client&#x27; (/nix/store/1q3gd2icqajsac5b31sq1176sidns5ll-python3.13-amqtt-0.11.3/lib/python3.13/site-packages/amqtt/client.py)
=============================== warnings summary ===============================
test_main.py:56
  test_main.py:56: PytestDeprecationWarning: test_ers is asynchronous and explicitly requests the &quot;event_loop&quot; fixture. Asynchronous fixtures and test functions should use &quot;asyncio.get_running_loop()&quot; instead.
    @pytest.mark.asyncio

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR volvooncall/mqtt.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
========================= 1 warning, 1 error in 0.32s ==========================</pre>
