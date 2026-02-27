From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cpptrace: fix Darwin tests
Date: Fri, 27 Feb 2026 11:02:32 +0000
Message-ID: <494663.c3972250491@nixpkgs.nixlore.dev>
In-Reply-To: <494663@nixpkgs.nixlore.dev>
References: <494663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494663#issuecomment-3972250491
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can also get rid of
>
> https://github.com/NixOS/nixpkgs/blob/0821e97707e334a778b647c7cd181aa2e57e6557/pkgs/by-name/od/odamex/package.nix#L46-L49
> right?

Revomed, but odamex still broken

Details

CMake Error at libraries/fltk-lib.cmake:37 (message):
  FLTK target not found.
Call Stack (most recent call first):
  libraries/CMakeLists.txt:143 (include)
