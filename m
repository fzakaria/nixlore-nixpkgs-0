From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socalabs-wavetable: init at 1.0.23
Date: Wed, 11 Feb 2026 16:54:57 +0000
Message-ID: <478112.rc2794399759@nixpkgs.nixlore.dev>
In-Reply-To: <478112.patch.5e80f3bf3c5b@nixpkgs.nixlore.dev>
References: <478112@nixpkgs.nixlore.dev> <478112.patch.5e80f3bf3c5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478112#discussion_r2794399759
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/socalabs-wavetable/package.nix b/pkgs/by-name/so/socalabs-wavetable/package.nix
> @@ -0,0 +1,153 @@
> [...]
> +  libX11,
> +  libXcomposite,
> +  libXcursor,
> +  libXinerama,
> +  libXrandr,
> +  libXtst,
> +  libXdmcp,
> +  libXext,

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
This PR (also #478118 and #478131) does not build on master because recently the package names for X11 libraries have been normalized (e.g. `libXcomposite` -> `libxcomposite`). See https://github.com/ilkecan/nixpkgs-review-gha/actions/runs/21914104198/job/63276332838#step:6:207 for the build error.
