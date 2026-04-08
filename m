From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obdautodoctor: init at 5.1.8
Date: Wed, 08 Apr 2026 22:27:56 +0000
Message-ID: <500692.rc3054518093@nixpkgs.nixlore.dev>
In-Reply-To: <500692.patch.224ac92e9aec@nixpkgs.nixlore.dev>
References: <500692@nixpkgs.nixlore.dev> <500692.patch.224ac92e9aec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500692#discussion_r3054518093
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obdautodoctor/package.nix b/pkgs/by-name/ob/obdautodoctor/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -D $src/obdautodoctor $out/bin/obdautodoctor
> +    install -D $src/obdautodoctor.png $out/share/icons/hicolor/128x128/apps/obdautodoctor.png
> +
> +    install -D $src/license.txt $out/share/licenses/obdautodoctor/license.txt
> +    install -D $src/lgpl-3.0.txt $out/share/licenses/obdautodoctor/lgpl-3.0.txt

```suggestion
    install -D obdautodoctor $out/bin/obdautodoctor
    install -D obdautodoctor.png $out/share/icons/hicolor/128x128/apps/obdautodoctor.png

    install -D license.txt $out/share/licenses/obdautodoctor/license.txt
    install -D lgpl-3.0.txt $out/share/licenses/obdautodoctor/lgpl-3.0.txt
```
