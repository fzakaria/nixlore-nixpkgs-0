From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.modus-themes-exporter: init at 0-unstable-2026-04-24
Date: Tue, 07 Jul 2026 01:18:28 +0000
Message-ID: <539106.rc3532969178@nixpkgs.nixlore.dev>
In-Reply-To: <539106.patch.0634617eb777@nixpkgs.nixlore.dev>
References: <539106@nixpkgs.nixlore.dev> <539106.patch.0634617eb777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539106#discussion_r3532969178
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/modus-themes-exporter/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/modus-themes-exporter/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  packageRequires = [ modus-themes ];
> +  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=HEAD" ]; };
> +
> +  meta = {
> +    description = "Export a Modus themes to another application";
> +    homepage = "https://github.com/protesilaos/modus-themes-exporter";
> +    maintainers = [ lib.maintainers.HeitorAugustoLN ];
> +    license = lib.licenses.gpl3Only;

```suggestion
    license = lib.licenses.gpl3Plus;
```

Looks like `gpl3Plus`: https://github.com/protesilaos/modus-themes-exporter/blob/a19c4b0f22d353afcd441fbbc6c0565858a86c9b/modus-themes-exporter.el#L16-L17

see also: https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206#p-28389-how-to-determine-license-3
