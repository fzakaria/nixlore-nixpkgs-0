From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisp: init at 1.6.1
Date: Sat, 25 Jul 2026 17:55:30 +0000
Message-ID: <542081.rc3650694700@nixpkgs.nixlore.dev>
In-Reply-To: <542081.patch.72e309d088b4@nixpkgs.nixlore.dev>
References: <542081@nixpkgs.nixlore.dev> <542081.patch.72e309d088b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542081#discussion_r3650694700
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whisp/package.nix b/pkgs/by-name/wh/whisp/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  python3,
> +  pkg-config,
> +  glib,
> +  gtk4,
> +  libadwaita,
> +  nix-update-script,
> +}:
> +python3.pkgs.buildPythonApplication (finalAttrs: {

```suggestion
python3Packages.buildPythonApplication (finalAttrs: {
```
