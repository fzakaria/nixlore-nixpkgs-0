From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ical: 13.3.0 -> 14.0.1, python3Packages.gcal-sync: 9.0.0 -> 9.1.0
Date: Mon, 20 Jul 2026 01:42:21 +0000
Message-ID: <540153.c5018074592@nixpkgs.nixlore.dev>
In-Reply-To: <540153@nixpkgs.nixlore.dev>
References: <540153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540153#issuecomment-5018074592
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540153`
Commit: `d73fe9a6e76d3e32c1a7c904808a2271dffb6d0e`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.google

  :white_check_mark: 13 packages built:

- python313Packages.aioautomower
- python313Packages.gcal-sync
- python313Packages.ical
- python313Packages.pyrainbird
- python314Packages.aioautomower
- python314Packages.gcal-sync
- python314Packages.ical
- python314Packages.pyrainbird
- tests.home-assistant-components.husqvarna_automower
- tests.home-assistant-components.local_calendar
- tests.home-assistant-components.local_todo
- tests.home-assistant-components.rainbird
- tests.home-assistant-components.remote_calendar

---

tests.home-assistant-components.google
<pre>  /nix/store/x88mm8gvwvp8vdmlpzs3nzhw0asvkrqy-python3.14-aiohttp-3.14.1/lib/python3.14/site-packages/aiohttp/web_request.py:192: DeprecationWarning: Setting custom Request._transport_sockname attribute is discouraged
    self._transport_sockname = protocol.sockname

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
1 snapshot failed.
=========================== short test summary info ============================
FAILED tests/components/google/test_diagnostics.py::test_diagnostics - AssertionError: assert [+ received] == [- snapshot]
    dict({
         ...
              &#x27;attendees_omitted&#x27;: False,
  +           &#x27;color_id&#x27;: None,
              &#x27;description&#x27;: &#x27;**REDACTED**&#x27;,
              ...
              &#x27;attendees_omitted&#x27;: False,
  +           &#x27;color_id&#x27;: None,
              &#x27;description&#x27;: &#x27;**REDACTED**&#x27;,
         ...
    })
================= 1 failed, 136 passed, 73 warnings in 10.51s ==================</pre>
