From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: remove hallucinated npmDepsFetcherVersion 3
Date: Sat, 01 Aug 2026 23:58:48 +0000
Message-ID: <548225.rc3696963104@nixpkgs.nixlore.dev>
In-Reply-To: <548225.patch.d3edf45a0723@nixpkgs.nixlore.dev>
References: <548225@nixpkgs.nixlore.dev> <548225.patch.d3edf45a0723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548225#discussion_r3696963104
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glitchtip/frontend.nix b/pkgs/by-name/gl/glitchtip/frontend.nix
> @@ -21,11 +21,12 @@ buildNpmPackage (finalAttrs: {
>  
>    nodejs = nodejs_22;
>  
> +  npmDepsFetcherVersion = 2;

Isn't it redundant?
