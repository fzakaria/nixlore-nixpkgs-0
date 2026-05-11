From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gpu-screen-recorder: add overlayUI option with UI package
Date: Mon, 11 May 2026 20:34:51 +0000
Message-ID: <519117.rc3221974244@nixpkgs.nixlore.dev>
In-Reply-To: <519117.patch.1ee6dd7581c4@nixpkgs.nixlore.dev>
References: <519117@nixpkgs.nixlore.dev> <519117.patch.1ee6dd7581c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519117#discussion_r3221974244
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +      --prefix XDG_DATA_DIRS : "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}" \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libglvnd ]}"
> +  '';
> +
> +  passthru.updateScript = gitUpdater { };
> +
> +  meta = {
> +    description = "Notification in the style of ShadowPlay.";

```suggestion
    description = "Notification in the style of ShadowPlay";
```

[Cannot end with a period.](https://nixos.org/manual/nixpkgs/stable/#var-meta-description)
