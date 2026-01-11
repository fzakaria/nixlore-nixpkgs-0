From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teams/nix: clarify relation to Nix team
Date: Sun, 11 Jan 2026 00:20:30 +0000
Message-ID: <478834.rc2679112026@nixpkgs.nixlore.dev>
In-Reply-To: <478834.patch.d4a597194f72@nixpkgs.nixlore.dev>
References: <478834@nixpkgs.nixlore.dev> <478834.patch.d4a597194f72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478834#discussion_r2679112026
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/OWNERS b/ci/OWNERS
> @@ -83,8 +83,9 @@
>  # @raitobezarius is not "code owner", but is listed here to be notified of changes
>  # pertaining to the Nix package manager.
>  # i.e. no authority over those files.
> -pkgs/tools/package-management/nix/                    @NixOS/nix-team @raitobezarius
> -nixos/modules/installer/tools/nix-fallback-paths.nix  @NixOS/nix-team @raitobezarius
> +# Otherwise keep in-sync with lib.teams.nix.
> +pkgs/tools/package-management/nix/                    @Artturin @Ericson2314 @lovesegfault @Mic92 @philiptaron @roberth @tomberek @xokdvium @raitobezarius
> +nixos/modules/installer/tools/nix-fallback-paths.nix  @Artturin @Ericson2314 @lovesegfault @Mic92 @philiptaron @roberth @tomberek @xokdvium @raitobezarius

BTW @raitobezarius do want notifications from this any more? Plenty of Lix releases since https://github.com/NixOS/nixpkgs/commit/bf7ddf86e49012c0e7111e06ec2a056d14fc4fde. I would suspect that you do not.
