From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lpips: init at 0.1.4
Date: Thu, 22 Jan 2026 21:39:54 +0000
Message-ID: <482810.rc2718736872@nixpkgs.nixlore.dev>
In-Reply-To: <482810.patch.d05b736694cb@nixpkgs.nixlore.dev>
References: <482810@nixpkgs.nixlore.dev> <482810.patch.d05b736694cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482810#discussion_r2718736872
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lpips/default.nix b/pkgs/development/python-modules/lpips/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "lpips" ];
> +
> +  meta = {
> +    description = "Learned Perceptual Image Patch Similarity metric";
> +    homepage = "https://github.com/richzhang/PerceptualSimilarity";
> +    changelog = "https://github.com/richzhang/PerceptualSimilarity/releases/tag/${src.tag}";

```suggestion
    changelog = "https://github.com/richzhang/PerceptualSimilarity/releases/tag/${finalAttrs.src.tag}";
```
