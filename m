From: "MultisampledNight" <MultisampledNight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovide: 0.15.0 -> 0.15.1
Date: Wed, 23 Jul 2025 20:57:28 +0000
Message-ID: <426936.rc2226674656@nixpkgs.nixlore.dev>
In-Reply-To: <426936.rc2217872161@nixpkgs.nixlore.dev>
References: <426936@nixpkgs.nixlore.dev> <426936.rc2217872161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426936#discussion_r2226674656
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neovide/package.nix b/pkgs/by-name/ne/neovide/package.nix
> @@ -26,17 +26,17 @@
> [...]
> +  version = "0.15.1";
>  
>    src = fetchFromGitHub {
>      owner = "neovide";
>      repo = "neovide";
>      tag = finalAttrs.version;
> -    hash = "sha256-MLiLddF53OXDPYuJbTAscezxN09mxZkuSOZtQz07JSE=";
> +    hash = "sha256-2iV3g6tcCkMF7sFG/GZDz3czPZNIDi6YLfrVzYO9jYI=";

FYI the skia version used hasn't been updated; this PR builds fine for me
