From: "CommentatorForAll" <CommentatorForAll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lix: init buildMachines
Date: Sat, 04 Jul 2026 12:02:02 +0000
Message-ID: <537162.rc3523166800@nixpkgs.nixlore.dev>
In-Reply-To: <537162.rc3523162984@nixpkgs.nixlore.dev>
References: <537162@nixpkgs.nixlore.dev> <537162.rc3523162984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537162#discussion_r3523166800
X-GitHub-Login: CommentatorForAll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/lix-remote-build.nix b/nixos/modules/config/lix-remote-build.nix
> @@ -0,0 +1,212 @@
> [...]
> +                      The number of concurrent jobs the build machine supports. The
> +                      build machine will enforce its own limits, but this allows hydra
> +                      to schedule better since there is no work-stealing between build
> +                      machines.
> +                    '';
> +                  };
> +                  speed-factor = mkOption {
> +                    type = types.int;

yes, we do. thanks for pointing that out
