From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plwm: init at 0.5
Date: Thu, 09 Jul 2026 17:06:13 +0000
Message-ID: <425585.rc3553438391@nixpkgs.nixlore.dev>
In-Reply-To: <425585.patch.33b4f6098aec@nixpkgs.nixlore.dev>
References: <425585@nixpkgs.nixlore.dev> <425585.patch.33b4f6098aec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425585#discussion_r3553438391
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plwm/package.nix b/pkgs/by-name/pl/plwm/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  libXrandr,
> +  swi-prolog,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "plwm";
> +  version = "0.5";
> +

```suggestion

  __structuredAttrs = true;
  strictDeps = true;

```
This is required for new packages. PR looks good otherwise.
