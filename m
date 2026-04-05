From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metaphlan: init at 4.2.4
Date: Sun, 05 Apr 2026 16:39:54 +0000
Message-ID: <504118.rc3037075670@nixpkgs.nixlore.dev>
In-Reply-To: <504118.patch.491f91291474@nixpkgs.nixlore.dev>
References: <504118@nixpkgs.nixlore.dev> <504118.patch.491f91291474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504118#discussion_r3037075670
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/metaphlan/package.nix b/pkgs/by-name/me/metaphlan/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  propagateBuildInputs = [ phylophlan ];
> +
> +  meta = {
> +    description = "Computational tool for profiling the composition of microbial communities from metagenomic shotgun sequencing data";
> +    homepage = "https://github.com/biobakery/MetaPhlAn";
> +    license = lib.licenses.mit;
> +    changelog = "https://github.com/biobakery/MetaPhlAn/releases/tag/${finalAttrs.tag}";

```suggestion
    changelog = "https://github.com/biobakery/MetaPhlAn/releases/tag/${finalAttrs.src.tag}";
```
