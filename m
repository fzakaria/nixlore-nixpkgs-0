From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: Replace custom logger with python logging framework
Date: Fri, 17 Apr 2026 12:01:17 +0000
Message-ID: <509687.rc3100080223@nixpkgs.nixlore.dev>
In-Reply-To: <509687.rc3076276011@nixpkgs.nixlore.dev>
References: <509687@nixpkgs.nixlore.dev> <509687.rc3076276011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509687#discussion_r3100080223
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/logger.py b/nixos/lib/test-driver/src/test_driver/logger.py
> @@ -56,146 +61,33 @@ def log_serial(self, message: str, machine: str) -> None:
> [...]
> -    def __init__(self, outfile: Path) -> None:
> -        self.tests: dict[str, JunitXMLLogger.TestCaseState] = {
> -            "main": self.TestCaseState()
> -        }
> -        self.currentSubtest = "main"
> -        self.outfile: Path = outfile
> -        self._print_serial_logs = True
> -        atexit.register(self.close)

@hertrste @lgrosche thank you for the input via the emoji reaction.

Even if i or @m1-s would research how these tests really work with gitlab etc. we essentially don't have insight or access to *your* configuration. would you please help us come up with a test that gives us a reliable information source if we still support your test compatibility?
