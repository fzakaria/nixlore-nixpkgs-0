From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/autossh-ng: init: autossh without autossh
Date: Tue, 10 Mar 2026 14:51:26 +0000
Message-ID: <490769.rc2912344349@nixpkgs.nixlore.dev>
In-Reply-To: <490769.rc2899563041@nixpkgs.nixlore.dev>
References: <490769@nixpkgs.nixlore.dev> <490769.rc2899563041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490769#discussion_r2912344349
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-rebuild-target-host-interrupted.nix b/nixos/tests/nixos-rebuild-target-host-interrupted.nix
> @@ -167,15 +162,16 @@
>                };
>  
>                # needed to make NIX_SSHOPTS work for nix-copy-closure
> +              # 2.31.3 (current default) break, 2.32.6 and 2.33.3 (current latest) work
> +              # let's use the default here again once the fix has made it there.

ah, yes: to inform when we can drop this customization
