From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reapply "nixos/nixpkgs.config: make use of the module defined in config
Date: Sun, 09 Aug 2026 16:54:14 +0000
Message-ID: <523622.rc3744535945@nixpkgs.nixlore.dev>
In-Reply-To: <523622.rc3744501167@nixpkgs.nixlore.dev>
References: <523622@nixpkgs.nixlore.dev> <523622.rc3744501167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523622#discussion_r3744535945
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -2,51 +2,12 @@
> [...]
> -
> -  optCall = f: x: if lib.isFunction f then f x else f;
> -
> -  mergeConfig =
> -    lhs_: rhs_:
> -    let
> -      lhs = optCall lhs_ { inherit lib pkgs; };
> -      rhs = optCall rhs_ { inherit lib pkgs; };

I'll have a look at this ~tomorrow. Is this somewhere in your personal config? Can I have a link or a minimal reproducer?
