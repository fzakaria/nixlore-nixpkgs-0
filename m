From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lorry: init at 3.1.1
Date: Sat, 06 Jun 2026 16:47:08 +0000
Message-ID: <528585.rc3367861838@nixpkgs.nixlore.dev>
In-Reply-To: <528585.patch.0a2291f1ce1f@nixpkgs.nixlore.dev>
References: <528585@nixpkgs.nixlore.dev> <528585.patch.0a2291f1ce1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528585#discussion_r3367861838
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lorry/package.nix b/pkgs/by-name/lo/lorry/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  };
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    description = "High performance software asset mirroring system.";
> +    homepage = "https://lorry.software";

might as well add those
```suggestion
    homepage = "https://lorry.software";
    changelog = "https://gitlab.com/CodethinkLabs/lorry/lorry2/-/blob/${finalAttrs.src.tag}/CHANGELOG.md";
    downloadPage = "https://gitlab.com/CodethinkLabs/lorry/lorry2";
```
