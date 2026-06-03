From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] losange: init at 0.10.1
Date: Wed, 03 Jun 2026 22:09:37 +0000
Message-ID: <526191.rc3352224245@nixpkgs.nixlore.dev>
In-Reply-To: <526191.patch.8b0c0e7afe0d@nixpkgs.nixlore.dev>
References: <526191@nixpkgs.nixlore.dev> <526191.patch.8b0c0e7afe0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526191#discussion_r3352224245
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/losange/package.nix b/pkgs/by-name/lo/losange/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    gappsWrapperArgs+=(
> +      --prefix PATH : "${lib.makeBinPath [ nodejs ]}"
> +    )
> +  '';
> +
> +  meta = {
> +    mainProgram = "losange";
> +    description = "A simple Stremio client for GNOME";

```suggestion
    description = "Simple Stremio client for GNOME";
```

See https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
