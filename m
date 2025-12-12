From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: move packages and modules to secshell maintainer
Date: Fri, 12 Dec 2025 20:47:51 +0000
Message-ID: <454244.rc2615540483@nixpkgs.nixlore.dev>
In-Reply-To: <454244.rc2602163204@nixpkgs.nixlore.dev>
References: <454244@nixpkgs.nixlore.dev> <454244.rc2602163204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454244#discussion_r2615540483
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/suricata/default.nix b/nixos/modules/services/networking/suricata/default.nix
> @@ -22,7 +22,7 @@ let
>      ;
>  in
>  {
> -  meta.maintainers = with lib.maintainers; [ felbinger ];
> +  meta.maintainers = with lib.teams; [ secshell ];

Seams like this does not exist? See CI
