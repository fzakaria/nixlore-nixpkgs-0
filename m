From: "Rixxc" <Rixxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-keylookup: init at 0.10.0
Date: Sat, 17 Oct 2026 06:44:25 +0000
Message-ID: <489352.rc4301773408@nixpkgs.nixlore.dev>
In-Reply-To: <489352.rc4300711056@nixpkgs.nixlore.dev>
References: <489352@nixpkgs.nixlore.dev> <489352.rc4300711056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489352#discussion_r4301773408
X-GitHub-Login: Rixxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/age-keylookup/package.nix b/pkgs/by-name/ag/age-keylookup/package.nix
> @@ -0,0 +1,34 @@
> +{
> +  lib,
> +  buildGoLatestModule,

Thanks for taking a look. Unfortunately the program won't build with buildGoModules, as it requires Go 1.27 and buildGoModules defaults to Go 1.26
