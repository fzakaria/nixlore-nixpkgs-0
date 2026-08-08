From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tauon: use libayatana-appindicator and expose it at runtime
Date: Sat, 08 Aug 2026 15:38:44 +0000
Message-ID: <549863.rc3740981551@nixpkgs.nixlore.dev>
In-Reply-To: <549863.rc3740966016@nixpkgs.nixlore.dev>
References: <549863@nixpkgs.nixlore.dev> <549863.rc3740966016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549863#discussion_r3740981551
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tauon/package.nix b/pkgs/by-name/ta/tauon/package.nix
> @@ -93,7 +93,7 @@ python3Packages.buildPythonApplication {
>      flac
>      game-music-emu
>      gtk3
> -    libappindicator
> +    libayatana-appindicator

I'll run `nixpkgs-review` and approve once that comes in, since that'll catch any build issues.
