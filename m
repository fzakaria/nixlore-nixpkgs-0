From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libblake3: fix cygwin build
Date: Sat, 06 Dec 2025 23:13:42 +0000
Message-ID: <468273.rc2595652627@nixpkgs.nixlore.dev>
In-Reply-To: <468273.patch.f64484c10e84@nixpkgs.nixlore.dev>
References: <468273@nixpkgs.nixlore.dev> <468273.patch.f64484c10e84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468273#discussion_r2595652627
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onetbb/package.nix b/pkgs/by-name/on/onetbb/package.nix
> @@ -105,5 +105,6 @@ stdenv.mkDerivation (finalAttrs: {
>        thoughtpolice
>        tmarkus
>      ];
> +    broken = hwloc.meta.broken;

That statement seems unnecessary. What is the idea of putting it here?
