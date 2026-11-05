From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _7kaa: 2.15.6 -> 2.15.7
Date: Thu, 05 Nov 2026 18:14:56 +0000
Message-ID: <582977.rc4484232282@nixpkgs.nixlore.dev>
In-Reply-To: <582977.rc4484196263@nixpkgs.nixlore.dev>
References: <582977@nixpkgs.nixlore.dev> <582977.rc4484196263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582977#discussion_r4484232282
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_7/_7kaa/package.nix b/pkgs/by-name/_7/_7kaa/package.nix
> @@ -40,23 +40,26 @@ gccStdenv.mkDerivation (finalAttrs: {
> [...]
> +  __structuredAttrs = true;
> +
> +  src = fetchgit {
> +    url = "https://git.code.sf.net/p/skfans/7kaa";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-kkM+kFQ+tGHS5NrVPeDMRWFQb7waESt8xOLfFGaGdgo=";
> +    hash = "sha256-XnRBZjdioZIBbmhh/IK2NpqhB/yno08hkV05XBt+1b0=";
>    };

The source is visible here: https://sourceforge.net/p/skfans/7kaa/ci/master/tree/.
