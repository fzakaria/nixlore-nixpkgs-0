From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cdesktopenv
Date: Thu, 11 Dec 2025 01:28:01 +0000
Message-ID: <468235.c3639642479@nixpkgs.nixlore.dev>
In-Reply-To: <468235@nixpkgs.nixlore.dev>
References: <468235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468235#issuecomment-3639642479
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can add
```nix
env.NIX_CFLAGS_COMPILE = "-Wno-error=int-conversion";
```
but then you'll hit another error.
