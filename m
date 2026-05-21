From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pathplanner: init at 2026.1.2
Date: Thu, 21 May 2026 23:38:12 +0000
Message-ID: <499329.rc3284957668@nixpkgs.nixlore.dev>
In-Reply-To: <499329.patch.eecf7a5821cd@nixpkgs.nixlore.dev>
References: <499329@nixpkgs.nixlore.dev> <499329.patch.eecf7a5821cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499329#discussion_r3284957668
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pathplanner/package.nix b/pkgs/by-name/pa/pathplanner/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  postInstall = ''
> +    install -Dm0644 $out/app/pathplanner/data/flutter_assets/images/icon.png $out/share/icons/hicolor/512x512/apps/pathplanner.png
> +  '';
> +
> +  meta = with lib; {
> +    description = "FRC motion profile generator and path editor for robots";
> +    homepage = "https://github.com/mjansen4857/pathplanner";

```suggestion
    homepage = "https://github.com/mjansen4857/pathplanner";
    changelog = "https://github.com/mjansen4857/pathplanner/releases/tag/${finalAttrs.src.tag}";
```
