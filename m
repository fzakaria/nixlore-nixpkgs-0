From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] perlPackages: bulk security updates
Date: Fri, 19 Jun 2026 01:47:42 +0000
Message-ID: <533010.rc3439846505@nixpkgs.nixlore.dev>
In-Reply-To: <533010.rc3438428697@nixpkgs.nixlore.dev>
References: <533010@nixpkgs.nixlore.dev> <533010.rc3438428697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533010#discussion_r3439846505
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -6870,15 +6908,17 @@ with self;
>      };
>    };
>  
> -  CryptArgon2 = buildPerlModule {
> +  CryptArgon2 = buildPerlModule rec {

Fixed, thanks for checking
