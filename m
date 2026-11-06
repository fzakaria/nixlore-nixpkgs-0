From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] snowflake*: adopt
Date: Fri, 06 Nov 2026 16:54:23 +0000
Message-ID: <584076.rc4495188618@nixpkgs.nixlore.dev>
In-Reply-To: <584076.rc4494869631@nixpkgs.nixlore.dev>
References: <584076@nixpkgs.nixlore.dev> <584076.rc4494869631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584076#discussion_r4495188618
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snowflake/package.nix b/pkgs/by-name/sn/snowflake/package.nix
> @@ -25,6 +25,7 @@ buildGoModule (finalAttrs: {
>      changelog = "https://gitlab.torproject.org/tpo/anti-censorship/pluggable-transports/snowflake/-/raw/v${finalAttrs.version}/ChangeLog";
>      maintainers = with lib.maintainers; [
>        bbjubjub
> +      sarahec

Oh! Dropped (it has plenty of help already).
