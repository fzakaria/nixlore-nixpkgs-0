From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labrador: init at 0-unstable-2026-01-05
Date: Tue, 06 Jan 2026 13:28:58 +0000
Message-ID: <477199.rc2664930515@nixpkgs.nixlore.dev>
In-Reply-To: <477199.patch.7e039ff1c859@nixpkgs.nixlore.dev>
References: <477199@nixpkgs.nixlore.dev> <477199.patch.7e039ff1c859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477199#discussion_r2664930515
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/labrador/package.nix b/pkgs/by-name/la/labrador/package.nix
> @@ -0,0 +1,164 @@
> [...]
> +# On NixOS, add to configuration.nix:
> +#   services.udev.extraRules = ''
> +#     ENV{ID_VENDOR_ID}=="03eb", ENV{ID_MODEL_ID}=="ba94", MODE="0666"
> +#     ENV{ID_VENDOR_ID}=="03eb", ENV{ID_MODEL_ID}=="a000", MODE="0666"
> +#     ENV{ID_VENDOR_ID}=="03eb", ENV{ID_MODEL_ID}=="2fe4", MODE="0666"
> +#   '';
> +#
> +{

```suggestion
{
```

Let's write that into a file, so that people can just add the package to services.udev.packages and write the doc into longDescription.
