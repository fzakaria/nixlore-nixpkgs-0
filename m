From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slskd: 0.24.5 -> 0.26.0
Date: Sat, 25 Jul 2026 20:37:47 +0000
Message-ID: <544340.rc3650984057@nixpkgs.nixlore.dev>
In-Reply-To: <544340.rc3650430352@nixpkgs.nixlore.dev>
References: <544340@nixpkgs.nixlore.dev> <544340.rc3650430352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544340#discussion_r3650984057
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/slskd.nix b/nixos/modules/services/web-apps/slskd.nix
> @@ -145,7 +145,7 @@ in
>                };
>              };
>  
> -            global = {
> +            transfers = {

I would still suggest having a release note anyways, it can help users.
