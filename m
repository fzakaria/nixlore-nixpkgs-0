From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jay: add wayland session, shell completions, update script
Date: Tue, 03 Mar 2026 10:23:30 +0000
Message-ID: <496158.rc2877427543@nixpkgs.nixlore.dev>
In-Reply-To: <496158.rc2877371201@nixpkgs.nixlore.dev>
References: <496158@nixpkgs.nixlore.dev> <496158.rc2877371201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496158#discussion_r2877427543
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jay/package.nix b/pkgs/by-name/ja/jay/package.nix
> @@ -53,8 +56,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    postInstall = ''
>      install -D etc/jay.portal $out/share/xdg-desktop-portal/portals/jay.portal
>      install -D etc/jay-portals.conf $out/share/xdg-desktop-portal/jay-portals.conf
> +    install -D etc/jay.desktop $out/share/wayland-sessions/jay.desktop
> +
> +    installShellCompletion --cmd jay \

Good catch, thank you.
