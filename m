From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] partydeck: init at 0.8.6
Date: Thu, 21 May 2026 01:26:07 +0000
Message-ID: <522351.rc3278084314@nixpkgs.nixlore.dev>
In-Reply-To: <522351.patch.38fb863dc759@nixpkgs.nixlore.dev>
References: <522351@nixpkgs.nixlore.dev> <522351.patch.38fb863dc759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522351#discussion_r3278084314
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/partydeck/package.nix b/pkgs/by-name/pa/partydeck/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +    repo = "partydeck";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-BLgaQxmnLaKWo/RFOCpdjwfoYnyHXxoJy1ImJU/8ceI=";
> +  };
> +
> +  cargoHash = "sha256-pPbMKyp3e3umhVwZ7Aj3T9RUPPTdZlGYgWUjUdy2YB8=";
> +
> +  strictDeps = true;

```suggestion
  __structuredAttrs = true;
```

`__structuredAttrs` needs to be enabled on all new packages
`strictDeps` is already enabled by default inside `buildRustPackage`
