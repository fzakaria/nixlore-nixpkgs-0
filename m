From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: enable c-ares
Date: Fri, 17 Oct 2025 08:12:16 +0000
Message-ID: <451579.rc2438786913@nixpkgs.nixlore.dev>
In-Reply-To: <451579.patch.766df53f7bfb@nixpkgs.nixlore.dev>
References: <451579@nixpkgs.nixlore.dev> <451579.patch.766df53f7bfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451579#discussion_r2438786913
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2574,6 +2574,7 @@ with pkgs;
>    cudatoolkit = cudaPackages.cudatoolkit;
>  
>    curlFull = curl.override {
> +    c-aresSupport = true;

`c-ares` is very light, so I think we can have this for the regular `curl` derivation, instead of just `curlFull`
