From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sipp: 3.7.3-unstable-2025-01-22 -> 3.7.5
Date: Sat, 11 Oct 2025 07:32:39 +0000
Message-ID: <446257.rc2422562748@nixpkgs.nixlore.dev>
In-Reply-To: <446257.patch.944905bbcd19@nixpkgs.nixlore.dev>
References: <446257@nixpkgs.nixlore.dev> <446257.patch.944905bbcd19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446257#discussion_r2422562748
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sipp/package.nix b/pkgs/by-name/si/sipp/package.nix
> @@ -11,13 +11,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "SIPp";
>      repo = "sipp";
> -    rev = "464cf74c7321069b51c10f0c37f19ba16c2e7138";
> -    hash = "sha256-mloeBKgDXmsa/WAUhlDsgNdhK8dpisGf3ti5UQQchJ8=";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-OPpP1iC+7LugZBn71KwpKsZw8R6E/M72U1digEnh3Bw=";

Checked on 2 different machines and got different results: `sha256-/GvpfQqAoY5WZZH51X6XvqWIzS45vnBVMaw4hU2siuY=` and `sha256-ysMEB9z46qfF2Uz/htwSEsYRBBDvYKCMvvJbwOXLEng=`. That's strange.
