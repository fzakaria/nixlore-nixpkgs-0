From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: aggregateModules fails when external kernel modules lack .ko.cer files
Date: Wed, 21 Oct 2026 12:42:02 +0000
Message-ID: <575192.c6316172960@nixpkgs.nixlore.dev>
In-Reply-To: <575192@nixpkgs.nixlore.dev>
References: <575192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575192#issuecomment-6316172960
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another thing too is that the framework kmod is being used in [nixos-hardware](https://github.com/NixOS/nixos-hardware/blob/efb6d0d5e2394c3c5416a18652808aba206c0988/framework/kmod.nix#L25), which was how I got affected by the same errors

I disabled it (is a flag) I think we should make a PR to it to disable it if kernel is over `6.14`.
