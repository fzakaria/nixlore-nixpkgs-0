From: "DESPsyched" <DESPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl5Packages.ConfigIniFiles: 3.000003 -> 3.002000
Date: Wed, 17 Jun 2026 08:02:01 +0000
Message-ID: <532280.rc3426532774@nixpkgs.nixlore.dev>
In-Reply-To: <532280.rc3422524791@nixpkgs.nixlore.dev>
References: <532280@nixpkgs.nixlore.dev> <532280.rc3422524791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532280#discussion_r3426532774
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -6027,10 +6027,10 @@ with self;
>  
>    ConfigIniFiles = buildPerlPackage {
>      pname = "Config-IniFiles";
> -    version = "3.000003";
> +    version = "3.002000";

Yikes, good catch. Fixed.
