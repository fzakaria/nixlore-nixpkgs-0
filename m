From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plasma-applet-resources-monitor: init at 3.1.1
Date: Tue, 21 Jul 2026 21:26:58 +0000
Message-ID: <443059.rc3625820176@nixpkgs.nixlore.dev>
In-Reply-To: <443059.patch.b48ae6214252@nixpkgs.nixlore.dev>
References: <443059@nixpkgs.nixlore.dev> <443059.patch.b48ae6214252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443059#discussion_r3625820176
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plasma-applet-resources-monitor/package.nix b/pkgs/by-name/pl/plasma-applet-resources-monitor/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  cmake,
> +  kdePackages,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "plasma-applet-resources-monitor";
> +  version = "3.1.1";
> +

```suggestion

 __structuredAttrs = true;
 strictDeps = true;

```
This is required for new packages.
