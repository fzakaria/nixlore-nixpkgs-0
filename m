From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jellyseerr: rename jellyseerr to seerr
Date: Wed, 25 Mar 2026 12:24:45 +0000
Message-ID: <500782.rc2987854879@nixpkgs.nixlore.dev>
In-Reply-To: <500782.rc2987836188@nixpkgs.nixlore.dev>
References: <500782@nixpkgs.nixlore.dev> <500782.rc2987836188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500782#discussion_r2987854879
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -105,7 +105,7 @@ In addition to numerous new and updated packages, this release has the following
>  
>  - [vmalert](https://victoriametrics.com/), an alerting engine for VictoriaMetrics. Available as [services.vmalert.instances](#opt-services.vmalert.instances._name_.enable).
>  
> -- [jellyseerr](https://github.com/Fallenbagel/jellyseerr), a web-based requests manager for Jellyfin, forked from Overseerr. Available as [services.jellyseerr](#opt-services.jellyseerr.enable).
> +- [jellyseerr](https://github.com/Fallenbagel/jellyseerr), a web-based requests manager for Jellyfin, forked from Overseerr. Available as `services.jellyseerr`.

I think it does make sense to update it. I don't know exactly how they work but IIUC GitHub redirects aren't necessarily forever and are relatively easy to break. If we know it redirects we should use the target. Although a better site overall is probably https://seerr.dev/ rather than GitHub.
