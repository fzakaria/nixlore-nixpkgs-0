From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notion-appimage: init at version 4.23.0
Date: Tue, 11 Nov 2025 22:20:47 +0000
Message-ID: <460767.rc2515995796@nixpkgs.nixlore.dev>
In-Reply-To: <460767.rc2515981296@nixpkgs.nixlore.dev>
References: <460767@nixpkgs.nixlore.dev> <460767.rc2515981296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460767#discussion_r2515995796
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/notion-appimage/package.nix b/pkgs/by-name/no/notion-appimage/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  version = "4.23.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/jcorbalanm/notion-appimage/releases/download/${version}/Notion-${version}-x86_64.AppImage";
> +    hash = "sha256:20c8a387bdb71c1ae41a0adf570cda0e9fda3f1dea4e91b5589239e5949ab21b";
> +  };
> +
> +  appimageContents = appimageTools.extract { inherit pname version src; };

`appimageContents` isn't used.
Did you try building and running this?
