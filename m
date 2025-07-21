From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytr: run pytest tests
Date: Mon, 21 Jul 2025 14:43:16 +0000
Message-ID: <426918.c3097076931@nixpkgs.nixlore.dev>
In-Reply-To: <426918@nixpkgs.nixlore.dev>
References: <426918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426918#issuecomment-3097076931
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems running pytests now!

```
Check whether the following modules can be imported: pytr
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
pytest flags: -m pytest
============================= test session starts ==============================
platform linux -- Python 3.13.5, pytest-8.3.5, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
collected 4 items

tests/test_event.py .                                                    [ 25%]
tests/test_event_csv_formatter.py ..                                     [ 75%]
tests/test_parsing.py .                                                  [100%]

============================== 4 passed in 0.26s ===============================
Finished executing pytestCheckPhase
Running phase: pytestcachePhase
@nix { "action": "setPhase", "phase": "pytestcachePhase" }
Running phase: pytestRemoveBytecodePhase
```
