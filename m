From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klaro: init at 1.0.1
Date: Tue, 19 May 2026 07:38:27 +0000
Message-ID: <478391.rc3264495785@nixpkgs.nixlore.dev>
In-Reply-To: <478391.patch.8547f6113cb4@nixpkgs.nixlore.dev>
References: <478391@nixpkgs.nixlore.dev> <478391.patch.8547f6113cb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478391#discussion_r3264495785
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/klaro/package.nix b/pkgs/by-name/kl/klaro/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  kdePackages,
> +  nix-update-script,
> +  translate-shell,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "klaro";
> +  version = "1.0.1";
> +

```suggestion

  __structuredAttrs = true;
  strictDeps = true;

```
