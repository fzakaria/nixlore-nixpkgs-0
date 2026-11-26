From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trafficserver10: init at 10.2.1
Date: Thu, 26 Nov 2026 14:57:15 +0000
Message-ID: <474177.rc4710081676@nixpkgs.nixlore.dev>
In-Reply-To: <474177.patch.d8160dd37f70@nixpkgs.nixlore.dev>
References: <474177@nixpkgs.nixlore.dev> <474177.patch.d8160dd37f70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474177#discussion_r4710081676
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trafficserver10/package.nix b/pkgs/by-name/tr/trafficserver10/package.nix
> @@ -0,0 +1,168 @@
> [...]
> +  enableWCCP ? true,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "trafficserver10";
> +  version = "10.2.0";
> +
> +  # 10.2.x drops the legacy PCRE1 dependency and links only PCRE2.

This comment doesn't really make sense here. Or am I missing something ?
