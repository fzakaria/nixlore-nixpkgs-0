From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmrs-gui: init at 1.5.1
Date: Wed, 03 Dec 2025 04:29:06 +0000
Message-ID: <467311.rc2583581147@nixpkgs.nixlore.dev>
In-Reply-To: <467311.patch.b4f6adc2a0dd@nixpkgs.nixlore.dev>
References: <467311@nixpkgs.nixlore.dev> <467311.patch.b4f6adc2a0dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467311#discussion_r2583581147
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmrs-gui/package.nix b/pkgs/by-name/nm/nmrs-gui/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    libadwaita
> +  ];
> +
> +  doCheck = false;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {

```suggestion
  meta = {
    changelog = "https://github.com/cachebag/nmrs/releases/tag/${finalAttrs.src.tag}";
```
