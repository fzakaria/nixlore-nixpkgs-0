From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thumbor: init at 7.7.7
Date: Sun, 16 Nov 2025 19:09:26 +0000
Message-ID: <442841.rc2532168436@nixpkgs.nixlore.dev>
In-Reply-To: <442841.patch.a1a7f6ed6ed8@nixpkgs.nixlore.dev>
References: <442841@nixpkgs.nixlore.dev> <442841.patch.a1a7f6ed6ed8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442841#discussion_r2532168436
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jpegiptc/default.nix b/pkgs/development/python-modules/jpegiptc/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "JpegIPTC"
> +  ];
> +
> +  meta = {
> +    description = "Extract APP13 (iptc data) from image and raw copy APP13 to another image";
> +    homepage = "https://github.com/gdegoulet/JpegIPTC";

```suggestion
    homepage = "https://github.com/gdegoulet/JpegIPTC";
    changelog = "https://github.com/gdegoulet/JpegIPTC/releases/tag/${src.tag}";
```
