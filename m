From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] koboldcpp: refactor, 1.119 -> 1.124
Date: Sun, 23 Aug 2026 18:31:04 +0000
Message-ID: <537338.rc3839265492@nixpkgs.nixlore.dev>
In-Reply-To: <537338.patch.c35a372aa83b@nixpkgs.nixlore.dev>
References: <537338@nixpkgs.nixlore.dev> <537338.patch.c35a372aa83b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537338#discussion_r3839265492
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -80,6 +127,14 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-WJVbzh4BGLiQdd/rzqSe2Q9PGqMpsqmQNQf33INJkd8=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "ggml-fix-gfx9-apu-detection.patch";
> +      url = "https://github.com/ggml-org/llama.cpp/commit/67eb56c430fd4e899b014437ed32e8b964245eb2.patch";

This is not merged upstream, please vendor
