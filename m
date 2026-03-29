From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compress-pptx: init at 1.3.1
Date: Sun, 29 Mar 2026 16:51:49 +0000
Message-ID: <496652.rc3006455504@nixpkgs.nixlore.dev>
In-Reply-To: <496652.patch.a670cfb10050@nixpkgs.nixlore.dev>
References: <496652@nixpkgs.nixlore.dev> <496652.patch.a670cfb10050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496652#discussion_r3006455504
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/compress-pptx/package.nix b/pkgs/by-name/co/compress-pptx/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    description = "Compress PPTX files";
> +    longDescription = ''
> +      Compress a PPTX or POTX file, converting all PNG/TIFF images to lossy
> +      JPEGs.
> +    '';
> +    homepage = "https://github.com/slhck/compress-pptx";
> +    license = licenses.mit;
> +    changelog = "https://github.com/slhck/compress-pptx/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/slhck/compress-pptx/releases/tag/${finalAttrs.src.tag}";
```
