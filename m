From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lsdisplay: init at 0.2.5; lsgpus: init at 0.2.6
Date: Sat, 22 Aug 2026 18:24:55 +0000
Message-ID: <555371.rc3836708466@nixpkgs.nixlore.dev>
In-Reply-To: <555371.patch.0ffac3101cec@nixpkgs.nixlore.dev>
References: <555371@nixpkgs.nixlore.dev> <555371.patch.0ffac3101cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555371#discussion_r3836708466
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lsgpus/package.nix b/pkgs/by-name/ls/lsgpus/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    python -m unittest discover -s tests -v
> +    runHook postCheck
> +  '';
> +
> +  meta = {
> +    description = "List GPUs with details — like lscpu/lsusb but for graphics cards";
> +    homepage = "https://github.com/AGuyMarc/lsgpu";
> +    changelog = "https://github.com/AGuyMarc/lsgpu/blob/v${version}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/AGuyMarc/lsgpu/blob/v${finalAttrs.version}/CHANGELOG.md";
```
