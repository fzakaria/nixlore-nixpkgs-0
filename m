From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbird: 0.49.0 -> 0.54.0 + split up + relicense
Date: Mon, 11 Aug 2025 17:58:26 +0000
Message-ID: <431976.rc2267578746@nixpkgs.nixlore.dev>
In-Reply-To: <431976.patch.f1277e543421@nixpkgs.nixlore.dev>
References: <431976@nixpkgs.nixlore.dev> <431976.patch.f1277e543421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431976#discussion_r2267578746
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -182,6 +182,9 @@
>  
>  - `services.monero` now includes the `environmentFile` option for adding secrets to the Monero daemon config.
>  
> +- `services.netbird.server` now uses dedicated packages split out due to relicensing of server components to AGPLv3 with version `0.53.0`,
> +

Nit: Please keep one blank line between each entry
