From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.click: 8.2.1 -> 8.3.1
Date: Thu, 23 Oct 2025 16:52:43 +0000
Message-ID: <454434.c3438082211@nixpkgs.nixlore.dev>
In-Reply-To: <454434@nixpkgs.nixlore.dev>
References: <454434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454434#issuecomment-3438082211
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to break python3Packages.flask:
```
=========================== short test summary info ============================
FAILED tests/test_cli.py::test_run_cert_path - Failed: DID NOT RAISE <class 'click.exceptions.BadParameter'>
FAILED tests/test_cli.py::test_run_exclude_patterns - click.exceptions.BadParameter: Required when using "--cert".
=================== 2 failed, 486 passed, 2 skipped in 2.19s ===================
```
See https://github.com/pallets/flask/issues/5836
