From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI: silent eval failures in staging for all architectures
Date: Sat, 31 Jan 2026 20:20:52 +0000
Message-ID: <485598.c3829278060@nixpkgs.nixlore.dev>
In-Reply-To: <485598@nixpkgs.nixlore.dev>
References: <485598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485598#issuecomment-3829278060
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nix/blob/77b6b01b727f0cd1324e431a32a8854768b957ef/src/libstore/derivation-options.cc#L365 defines a bunch of checkers. It's not cleat from the error message what rejects the build: platform mismatch, zero local builders or something about feature set comparison. It looks like not feature set. Maybe the darwin builders were updated?
