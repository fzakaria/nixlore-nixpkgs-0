From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asphalt: init at 2.0.2
Date: Thu, 16 Jul 2026 10:31:32 +0000
Message-ID: <506404.rc3594652551@nixpkgs.nixlore.dev>
In-Reply-To: <506404.patch.2d69846ce83b@nixpkgs.nixlore.dev>
References: <506404@nixpkgs.nixlore.dev> <506404.patch.2d69846ce83b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506404#discussion_r3594652551
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asphalt/package.nix b/pkgs/by-name/as/asphalt/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  fetchFromGitHub,
> +  versionCheckHook,
> +  nix-update-script,
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "asphalt";
> +  version = "1.2.0";
> +

```suggestion

  __structuredAttrs = true;
  strictDeps = true;

```
Required for new packages
