From: "KirisameLonnet" <KirisameLonnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] kdePackages: enable macOS builds for KDE Connect and frameworks
Date: Sun, 18 Jan 2026 18:29:53 +0000
Message-ID: <481022.rc2702625901@nixpkgs.nixlore.dev>
In-Reply-To: <481022.rc2702369196@nixpkgs.nixlore.dev>
References: <481022@nixpkgs.nixlore.dev> <481022.rc2702369196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481022#discussion_r2702625901
X-GitHub-Login: KirisameLonnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/kdeconnect-kde/default.nix b/pkgs/kde/gear/kdeconnect-kde/default.nix
> @@ -18,6 +19,10 @@ mkKdeDerivation {
>      (replaceVars ./hardcode-sshfs-path.patch {
>        sshfs = lib.getExe sshfs;
>      })
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    # Fixes macOS build by disabling incompatible D-Bus interfaces, plugins, and tests
> +    ./darwin-compatibility.patch

I must sleep to get ready for tomorrow's final test
So sorry I can't continue it today 🫠
