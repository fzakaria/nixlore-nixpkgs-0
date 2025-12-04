From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.1-alpha.29 -> 0.0.1-alpha.31
Date: Thu, 04 Dec 2025 21:13:16 +0000
Message-ID: <467553.c3614342657@nixpkgs.nixlore.dev>
In-Reply-To: <467553@nixpkgs.nixlore.dev>
References: <467553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467553#issuecomment-3614342657
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How, odd, it appears to be this test:
https://github.com/astral-sh/ruff/blob/fdcb5a7e731c934d2820cef74b60c16a838a9c97/crates/ty/tests/cli/python_environment.rs#L2046

which does not do any writes, which contradicts `ExecutableFileBusy`
https://doc.rust-lang.org/std/io/enum.ErrorKind.html#variant.ExecutableFileBusy
