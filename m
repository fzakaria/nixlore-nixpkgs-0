From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: phpPackages.phpstan: Failing without composer environment
Date: Fri, 23 Jan 2026 09:03:55 +0000
Message-ID: <474098.c3789163274@nixpkgs.nixlore.dev>
In-Reply-To: <474098@nixpkgs.nixlore.dev>
References: <474098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474098#issuecomment-3789163274
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey !

Yes, I just added the tag and will do the backport.

> Btw. wouldn't a simple version test help catch these kind of errors?
> https://github.com/NixOS/nixpkgs/blob/nixos-25.11/pkgs/by-name/st/stu/package.nix#L22

It was in place... but the issue was not triggered when doing `--version`.

Backport is ready for review at https://github.com/NixOS/nixpkgs/pull/482972
