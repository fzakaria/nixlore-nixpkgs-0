From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qidi-studio: init at 2.04.01.11
Date: Sun, 01 Feb 2026 23:58:35 +0000
Message-ID: <481347.rc2752142962@nixpkgs.nixlore.dev>
In-Reply-To: <481347@nixpkgs.nixlore.dev>
References: <481347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481347#discussion_r2752142962
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qi/qidi-studio-bin/package.nix b/pkgs/by-name/qi/qidi-studio-bin/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    install -m 444 -D ${appimageContents}/QIDIStudio.desktop $out/share/applications/QIDIStudio.desktop
> +    install -m 444 -D ${appimageContents}/QIDIStudio.png \
> +      $out/share/icons/hicolor/scalable/apps/QIDIStudio.png
> +    substituteInPlace $out/share/applications/QIDIStudio.desktop \
> +      --replace-fail 'Exec=AppRun' 'Exec=${pname}'
> +    wrapProgram "$out/bin/${pname}" \
> +      --set-default WEBKIT_DISABLE_COMPOSITING_MODE 0 \
> +      --set-default WEBKIT_DISABLE_DMABUF_RENDERER 0 \

```suggestion
      --set-default WEBKIT_DISABLE_DMABUF_RENDERER 0
```
