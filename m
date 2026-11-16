From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloodhound-ce: 8.3.1 -> 9.9.0
Date: Mon, 16 Nov 2026 13:06:25 +0000
Message-ID: <582772.rc4586084142@nixpkgs.nixlore.dev>
In-Reply-To: <582772.patch.f6a51c43848d@nixpkgs.nixlore.dev>
References: <582772@nixpkgs.nixlore.dev> <582772.patch.f6a51c43848d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582772#discussion_r4586084142
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bloodhound-ce/package.nix b/pkgs/by-name/bl/bloodhound-ce/package.nix
> @@ -1,45 +1,60 @@
> [...]
> -  buildGoModule,
> +  buildGo127Module,
>    fetchFromGitHub,
>    fetchurl,
>    lib,
>    makeWrapper,
> -  nodejs_22,
> +  nodejs_26,

Is 26 specifically required? Wondering if we can just use `nodejs`
