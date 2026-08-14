From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: enable structuredAttrs
Date: Fri, 14 Aug 2026 12:50:11 +0000
Message-ID: <551612.rc3783731856@nixpkgs.nixlore.dev>
In-Reply-To: <551612.rc3768431058@nixpkgs.nixlore.dev>
References: <551612@nixpkgs.nixlore.dev> <551612.rc3768431058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551612#discussion_r3783731856
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jq/jq/package.nix b/pkgs/by-name/jq/jq/package.nix
> @@ -117,6 +117,8 @@ stdenv.mkDerivation (finalAttrs: {
>      };
>    };
>  
> +  __structuredAttrs = true;

If you like - I'm used to putting it just above `meta`.
