From: "clarkadamp" <clarkadamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/sqm: Add smart queue management scripts
Date: Sun, 30 Nov 2025 22:35:04 +0000
Message-ID: <438127.rc2575050208@nixpkgs.nixlore.dev>
In-Reply-To: <438127.rc2404470478@nixpkgs.nixlore.dev>
References: <438127@nixpkgs.nixlore.dev> <438127.rc2404470478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438127#discussion_r2575050208
X-GitHub-Login: clarkadamp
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

I made a reference to a config option that checks/attempts to load all of these, so they are required

I could take this out, but it feels more complete keeping it in.
