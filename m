From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vineflower: init at 1.12.0
Date: Tue, 08 Sep 2026 21:27:24 +0000
Message-ID: <561417.rc3962408153@nixpkgs.nixlore.dev>
In-Reply-To: <561417.patch.8e20168a2ea7@nixpkgs.nixlore.dev>
References: <561417@nixpkgs.nixlore.dev> <561417.patch.8e20168a2ea7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561417#discussion_r3962408153
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vineflower/package.nix b/pkgs/by-name/vi/vineflower/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +  jre_headless,
> +  makeWrapper,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "vineflower";
> +  version = "1.12.0";
> +

```suggestion

__structuredAttrs = true;

```
