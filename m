From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 0.6.0 -> 0.7.0
Date: Fri, 23 Oct 2026 16:49:53 +0000
Message-ID: <577927.rc4362049635@nixpkgs.nixlore.dev>
In-Reply-To: <577927.patch.b4e168270873@nixpkgs.nixlore.dev>
References: <577927@nixpkgs.nixlore.dev> <577927.patch.b4e168270873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577927#discussion_r4362049635
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -117,16 +117,10 @@ effectiveStdenv.mkDerivation (finalAttrs: {
> [...]
>    patches = [
> -    # Initialize dynamically loaded backends before generating test models.
> -    # https://github.com/ggml-org/llama.cpp/pull/30034
> -    (fetchpatch {
> -      url = "https://github.com/ggml-org/llama.cpp/commit/07ccce23cf7fe3c84e13d810accff672b1d966bf.patch";
> -      hash = "sha256-KtsPcveFM51fY1hDWntiqCW/KHoWLv05Gmnhd1U/9Zs=";
> -    })
>    ];

Just get rid of `patches = ` entirely.
