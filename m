From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/sqm: Add smart queue management scripts
Date: Sun, 05 Oct 2025 12:51:47 +0000
Message-ID: <438127.rc2404470478@nixpkgs.nixlore.dev>
In-Reply-To: <438127.patch.d5a3bd3d7f27@nixpkgs.nixlore.dev>
References: <438127@nixpkgs.nixlore.dev> <438127.patch.d5a3bd3d7f27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438127#discussion_r2404470478
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sqm.nix b/nixos/modules/services/networking/sqm.nix
> @@ -0,0 +1,213 @@
> [...]
> +        "cls_fw"
> +        "cls_u32"
> +        "sch_cake"
> +        "sch_fq_codel"
> +        "sch_htb"
> +        "sch_ingress"
> +      ];
> +      environment.etc."sqm/sqm.conf" = {

Is this needed for the service not to crash? If so, could you add a comment stating so?
