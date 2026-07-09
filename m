From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cormorant: init at 4.002
Date: Thu, 09 Jul 2026 09:30:47 +0000
Message-ID: <434347.rc3550472088@nixpkgs.nixlore.dev>
In-Reply-To: <434347.patch.57f5d6aed97a@nixpkgs.nixlore.dev>
References: <434347@nixpkgs.nixlore.dev> <434347.patch.57f5d6aed97a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434347#discussion_r3550472088
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cormorant/package.nix b/pkgs/by-name/co/cormorant/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "cormorant";
> +  version = "4.002";
> +

```suggestion

  __structuredAttrs = true;
  strictDeps = true;

```
Required for new packages
