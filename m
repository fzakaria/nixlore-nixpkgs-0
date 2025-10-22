From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] various: migrate applications/audio to by-name/ part 2
Date: Wed, 22 Oct 2025 11:48:52 +0000
Message-ID: <454032.rc2451821293@nixpkgs.nixlore.dev>
In-Reply-To: <454032.patch.b420ad063c7d@nixpkgs.nixlore.dev>
References: <454032@nixpkgs.nixlore.dev> <454032.patch.b420ad063c7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454032#discussion_r2451821293
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11019,8 +10997,7 @@ with pkgs;
>  
>    espeak-classic = callPackage ../applications/audio/espeak { };
>  
> -  espeak-ng = callPackage ../applications/audio/espeak-ng { };
> -  espeak = res.espeak-ng;
> +  espeak = espeak-ng;

This should be in aliases
