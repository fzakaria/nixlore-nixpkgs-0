From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.syne-tune: init at 0.14.2
Date: Sat, 30 Aug 2025 09:55:15 +0000
Message-ID: <438533.c3239159090@nixpkgs.nixlore.dev>
In-Reply-To: <438533@nixpkgs.nixlore.dev>
References: <438533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438533#issuecomment-3239159090
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❌ 2 packages failed to build: 
python312Packages.syne-tune
python312Packages.syne-tune.dist

FAILED tst/experiments/test_plotting.py::test_filter_final_row_per_trial - Failed: Timeout (>1.0s) from pytest-timeout.
```
The CI build fails for `x86_64-linux` for python 312, however it seems to build fine locally, no sure if I should increase the `pytest-timeout`.
