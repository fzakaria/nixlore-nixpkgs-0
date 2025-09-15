From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thumbor: init at 7.7.7
Date: Mon, 15 Sep 2025 06:49:56 +0000
Message-ID: <442841.rc2348029195@nixpkgs.nixlore.dev>
In-Reply-To: <442841.patch.a1a7f6ed6ed8@nixpkgs.nixlore.dev>
References: <442841@nixpkgs.nixlore.dev> <442841.patch.a1a7f6ed6ed8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442841#discussion_r2348029195
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jpegiptc/default.nix b/pkgs/development/python-modules/jpegiptc/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "JpegIPTC"
> +  ];
> +
> +  meta = {
> +    description = "The purpose is to extract APP13 (iptc data) from image and raw copy APP13 to another image";

```suggestion
    description = "Extract APP13 (iptc data) from image and raw copy APP13 to another image";
```
