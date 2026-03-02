From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydrus: update dependecies, set mainProgram
Date: Mon, 02 Mar 2026 13:00:51 +0000
Message-ID: <462517.rc2872317767@nixpkgs.nixlore.dev>
In-Reply-To: <462517.patch.9464247f1992@nixpkgs.nixlore.dev>
References: <462517@nixpkgs.nixlore.dev> <462517.patch.9464247f1992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462517#discussion_r2872317767
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pillow-jpegxl-plugin/default.nix b/pkgs/development/python-modules/pillow-jpegxl-plugin/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "pillow_jxl"
> +  ];
> +
> +  meta = {
> +    description = "Pillow plugin that adds support for JPEG XL files";

```suggestion
  meta = {
    changelog = "https://github.com/Isotr0py/pillow-jpegxl-plugin/releases/tag/v${version}";
    description = "Pillow plugin that adds support for JPEG XL files";
```
