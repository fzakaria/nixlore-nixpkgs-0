From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Misc fixes from testing closure of #496560
Date: Fri, 13 Mar 2026 09:01:02 +0000
Message-ID: <497910.rc2929925109@nixpkgs.nixlore.dev>
In-Reply-To: <497910@nixpkgs.nixlore.dev>
References: <497910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497910#discussion_r2929925109
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kronosnet/package.nix b/pkgs/by-name/kr/kronosnet/package.nix
> @@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
>      owner = "kronosnet";
>      repo = "kronosnet";
>      rev = "v${finalAttrs.version}";
> -    sha256 = "sha256-g2AgVAFEmRlMaqH7uRabSNJP0ehUQ6Iws4LT2iB8kTA=";
> +    sha256 = "sha256-6W8b5M97L1KxissLJej67v1+OhB7Pm+qLDSpjp8PF4c=";

Slightly worried about a VPN silently moving the tag, have you seen that @ryantm ?
