From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] greenlight-stream: init at 2.4.2
Date: Tue, 09 Jun 2026 14:53:47 +0000
Message-ID: <521460.rc3381622474@nixpkgs.nixlore.dev>
In-Reply-To: <521460@nixpkgs.nixlore.dev>
References: <521460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521460#discussion_r3381622474
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/greenlight/package.nix b/pkgs/by-name/gr/greenlight/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +
> +  desktopItem = makeDesktopItem {
> +    name = "greenlight";
> +    exec = "greenlight %U";
> +    icon = "${finalAttrs.src}/packages/desktop/flatpak/io.github.unknownskl.greenlight.png";
> +    desktopName = "Greenlight";
> +    genericName = "Desktop client for Greenlight-Desktop";
> +    comment = "${finalAttrs.meta.description}";

```suggestion
    comment = finalAttrs.meta.description;
```
