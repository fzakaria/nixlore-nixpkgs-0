From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thumper: init at 0.2.1
Date: Fri, 19 Dec 2025 21:33:39 +0000
Message-ID: <472319.rc2636362544@nixpkgs.nixlore.dev>
In-Reply-To: <472319.patch.3b9033a12a08@nixpkgs.nixlore.dev>
References: <472319@nixpkgs.nixlore.dev> <472319.patch.3b9033a12a08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472319#discussion_r2636362544
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thumper/package.nix b/pkgs/by-name/th/thumper/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  cargoHash = "sha256-m8B0+w0BddK8wQgaFfVUUPYdSDvqfs++A0a0WTIF5Qo=";
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "A tool to sync files from a local folder into a folder in a BunnyCDN Storage Zone";

```suggestion
    description = "Tool to sync files from a local folder into a folder in a BunnyCDN Storage Zone";
```
https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/meta.chapter.md#description-var-meta-description

we generally avoid starting description with an article
