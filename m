From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gearmulator: init at 2.1.1
Date: Wed, 11 Feb 2026 18:32:14 +0000
Message-ID: <478311.rc2794832742@nixpkgs.nixlore.dev>
In-Reply-To: <478311.patch.fc68b03d7fd0@nixpkgs.nixlore.dev>
References: <478311@nixpkgs.nixlore.dev> <478311.patch.fc68b03d7fd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478311#discussion_r2794832742
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gearmulator/package.nix b/pkgs/by-name/ge/gearmulator/package.nix
> @@ -0,0 +1,157 @@
> [...]
> +  libX11,
> +  libXcomposite,
> +  libXcursor,
> +  libXinerama,
> +  libXrandr,
> +  libXtst,
> +  libXdmcp,
> +  libXext,

This PR does not build on master because the X11 library names are changed
```suggestion
  libx11,
  libxcomposite,
  libxcursor,
  libxinerama,
  libxrandr,
  libxtst,
  libxdmcp,
  libxext,
```
