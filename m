From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spdlog: fix musl build
Date: Sat, 07 Mar 2026 13:27:31 +0000
Message-ID: <495483.rc2899731240@nixpkgs.nixlore.dev>
In-Reply-To: <495483.patch.e783cdf76a45@nixpkgs.nixlore.dev>
References: <495483@nixpkgs.nixlore.dev> <495483.patch.e783cdf76a45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495483#discussion_r2899731240
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spdlog/package.nix b/pkgs/by-name/sp/spdlog/package.nix
> @@ -25,6 +25,15 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-bL3hQmERXNwGmDoi7+wLv/TkppGhG6cO47k1iZvJGzY=";
>    };
>  
> +  patches = [
> +    (fetchurl {

Shouldn't this be fetchpatch?  Would be news to me if GitHub-generated patches were reproducible even with full_index.
