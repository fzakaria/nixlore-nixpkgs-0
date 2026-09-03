From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/opengist: init; opengist: add git to path
Date: Thu, 03 Sep 2026 10:04:21 +0000
Message-ID: <555141.rc3923378487@nixpkgs.nixlore.dev>
In-Reply-To: <555141.rc3922470938@nixpkgs.nixlore.dev>
References: <555141@nixpkgs.nixlore.dev> <555141.rc3922470938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555141#discussion_r3923378487
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opengist/service.nix b/pkgs/by-name/op/opengist/service.nix
> @@ -0,0 +1,79 @@
> +# Non-module dependencies (`importApply`)
> +{ pkgs }:

No, see for eg. https://github.com/NixOS/nixpkgs/pull/554366/changes#diff-661beae1aa3a8415c1a2d5bcdfb059fe8ff5c226df4f62e002e9f7a0963f0fd6R49

and other modular service `package` definitions in the repo, eg. the pristine example of modular services is `ghostunnel` which was the first introduced, https://github.com/NixOS/nixpkgs/blob/be715602ea18fad958ddc31a0b1c4537101b5b9d/pkgs/by-name/gh/ghostunnel/service.nix#L29
