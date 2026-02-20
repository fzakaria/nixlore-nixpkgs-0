From: "psentee" <psentee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pgloader: Fails to build on darwin
Date: Fri, 20 Feb 2026 16:01:35 +0000
Message-ID: <491773.c3935751272@nixpkgs.nixlore.dev>
In-Reply-To: <491773@nixpkgs.nixlore.dev>
References: <491773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491773#issuecomment-3935751272
X-GitHub-Login: psentee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand lisp well enough to know what's the root of the problem, but it coincided with SBCL 2.6 and other bug reports I found for this error message (also without an obvious fix) refer to 2.6. With SBCL 2.5 it builds fine for `aarch64-linux`:

```nix
pkgs.pgloader.override {sbcl = pkgs.sbcl_2_5_10;}
```
