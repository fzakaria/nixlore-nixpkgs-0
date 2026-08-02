From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxyman: add darwin support
Date: Sun, 02 Aug 2026 10:20:23 +0000
Message-ID: <547567.rc3698681198@nixpkgs.nixlore.dev>
In-Reply-To: <547567.rc3691907157@nixpkgs.nixlore.dev>
References: <547567@nixpkgs.nixlore.dev> <547567.rc3691907157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547567#discussion_r3698681198
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proxyman/package.nix b/pkgs/by-name/pr/proxyman/package.nix
> @@ -1,63 +1,60 @@
> [...]
> -  src = appimageContents;
> -
> -  extraInstallCommands = ''
> -    install -Dm444 ${appimageContents}/proxyman.desktop -t $out/share/applications
> -    install -Dm444 ${appimageContents}/proxyman.png -t $out/share/icons/hicolor/256x256/apps
> -    substituteInPlace $out/share/applications/proxyman.desktop \
> -      --replace-fail "Exec=AppRun" "Exec=proxyman --"
> +  updateScript = writeShellScript "proxyman-update-script" ''

Thank you, I will merge then once I get a green tick 🙏🏻
