From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaziPlugins: update on 2026-01-16
Date: Fri, 16 Jan 2026 16:56:13 +0000
Message-ID: <480748.rc2699265545@nixpkgs.nixlore.dev>
In-Reply-To: <480748.patch.212a25d9e0a1@nixpkgs.nixlore.dev>
References: <480748@nixpkgs.nixlore.dev> <480748.patch.212a25d9e0a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480748#discussion_r2699265545
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/plugins/piper/default.nix b/pkgs/by-name/ya/yazi/plugins/piper/default.nix
> @@ -5,13 +5,13 @@
>  }:
>  mkYaziPlugin {
>    pname = "piper.yazi";
> -  version = "25.9.15-unstable-2025-12-31";
> +  version = "25.9.15-unstable-2026-01-12";

I see that yazi-rs/plugins has [no tags](https://github.com/yazi-rs/plugins/tags). Shouldn't this be `0-unstable-...`?
