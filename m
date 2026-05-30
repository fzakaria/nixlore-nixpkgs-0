From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Sat, 30 May 2026 09:12:30 +0000
Message-ID: <524420.rc3328498419@nixpkgs.nixlore.dev>
In-Reply-To: <524420.patch.d7431098cac2@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.patch.d7431098cac2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r3328498419
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/pelican-panel/package.nix b/pkgs/by-name/pe/pelican-panel/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +    cp -r ${frontendAssets} $out/public/build
> +  '';
> +
> +  dontFixup = true;
> +
> +  meta = {
> +    maintainers = [ lib.maintainers.oskardotglobal ];
> +    homepage = "https://pelican.dev";

```suggestion
    homepage = "https://pelican.dev";
    changelog = "https://github.com/pelican-dev/panel/releases/tag/${version}";
```
