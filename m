From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.python-telegram-bot: 22.7 -> 22.8
Date: Fri, 02 Oct 2026 08:53:42 +0000
Message-ID: <569373.c5948557261@nixpkgs.nixlore.dev>
In-Reply-To: <569373@nixpkgs.nixlore.dev>
References: <569373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569373#issuecomment-5948557261
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 569373`
Commit: `01cde64161b410f039c64ab432e38c3d9bbcc166`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- python313Packages.python-telegram-bot

  ✅ 5 packages built:

- python314Packages.python-telegram-bot
- tests.home-assistant-components.telegram_bot
- tests.home-assistant-components.telegram
- errbot
- flexget

---

python313Packages.python-telegram-bot
<pre>            (Conflict(&quot;test message&quot;), [&quot;message&quot;]),
            (PassportDecryptionError(&quot;test message&quot;), [&quot;message&quot;]),
            (InvalidCallbackData(&quot;test data&quot;), [&quot;callback_data&quot;]),
            (EndPointNotFound(&quot;endPoint&quot;), [&quot;message&quot;]),
        ],
    )
    def test_errors_pickling(self, exception, attributes):
        pickled = pickle.dumps(exception)
        unpickled = pickle.loads(pickled)
        assert type(unpickled) is type(exception)
&gt;       assert str(unpickled) == str(exception)
E       AssertionError: assert &#x27;Flood contro...ry in 0:00:12&#x27; == &#x27;Flood contro...in 12 seconds&#x27;
E
E         - Flood control exceeded. Retry in 12 seconds
E         ?                                    --------
E         + Flood control exceeded. Retry in 0:00:12
E         ?                                  +++++

tests/test_error.py:146: AssertionError
================= 1 failed, 1306 passed, 13 skipped in 33.01s ==================</pre>
