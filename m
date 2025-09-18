From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freelens: v1.5.3
Date: Thu, 18 Sep 2025 16:18:45 +0000
Message-ID: <444011.rc2360138334@nixpkgs.nixlore.dev>
In-Reply-To: <444011.patch.5358374d1cea@nixpkgs.nixlore.dev>
References: <444011@nixpkgs.nixlore.dev> <444011.patch.5358374d1cea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444011#discussion_r2360138334
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freelens/package.nix b/pkgs/by-name/fr/freelens/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
> +    install -m 444 -D ${appimageContents}/${pname}.png $out/share/icons/hicolor/256x256/apps/${pname}.png
> +    substituteInPlace $out/share/applications/${pname}.desktop --replace-fail 'Exec=AppRun' 'Exec=${pname}'
> +    wrapProgram $out/bin/${pname} --set XDG_CURRENT_DESKTOP GNOME
> +  '';
> +
> +  meta = {
> +    description = "Freelens is a free and open-source user interface designed for managing Kubernetes clusters.";

```suggestion
    description = "Free and open-source user interface designed for managing Kubernetes clusters";
```
