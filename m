From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlyre: init at 0.9.0
Date: Thu, 04 Jun 2026 09:50:02 +0000
Message-ID: <527886.rc3355045414@nixpkgs.nixlore.dev>
In-Reply-To: <527886.rc3354638164@nixpkgs.nixlore.dev>
References: <527886@nixpkgs.nixlore.dev> <527886.rc3354638164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527886#discussion_r3355045414
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/texlyre/package.nix b/pkgs/by-name/te/texlyre/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +    url = "https://github.com/TeXlyre/drawio-embed-mirror/archive/refs/tags/v29.7.9.zip";
> +    hash = "sha256-mj+i+6n14Koo9TYaygrCgFg0OLfBZnnL6rE3PkJGa9w=";
> +  };
> +  busytexAssets = fetchzip {
> +    url = "https://github.com/TeXlyre/texlyre-busytex/releases/download/assets-v1.1.1/busytex-assets.tar.gz";
> +    hash = "sha256-CLhLYLNXsJflX6o642EEJu+hxwoy3zkzfAOShiZGVPg=";
> +    stripRoot = false;
> +  };

Done, I placed them in the passthru.
