From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] various: migrate applications/audio to by-name/ part 2
Date: Wed, 22 Oct 2025 11:53:58 +0000
Message-ID: <454032.rc2451833342@nixpkgs.nixlore.dev>
In-Reply-To: <454032.rc2451821293@nixpkgs.nixlore.dev>
References: <454032@nixpkgs.nixlore.dev> <454032.rc2451821293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454032#discussion_r2451833342
X-GitHub-Login: wolfgangwalther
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

I'm not 100% sure about which of the two should be the alias.

I am 100% sure that this out of scope for this PR, though. This was **not** introduced here.

Feel free to open a PR to improve it!
