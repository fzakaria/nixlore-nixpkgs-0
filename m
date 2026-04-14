From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayle: init at 0.2.1
Date: Tue, 14 Apr 2026 17:00:08 +0000
Message-ID: <503416.rc3081135344@nixpkgs.nixlore.dev>
In-Reply-To: <503416.rc3081122272@nixpkgs.nixlore.dev>
References: <503416@nixpkgs.nixlore.dev> <503416.rc3081122272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503416#discussion_r3081135344
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wayle/package.nix b/pkgs/by-name/wa/wayle/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +    owner = "wayle-rs";
> +    repo = "wayle";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-jvga9yBhr7qaGipVtECJeB5jn6HShv4zoRJogYFIeCU=";
> +  };
> +
> +  cargoHash = "sha256-2mlBz0tMC5dv/BE1RYor265+784bzCAGRklN3A/qhPc=";
> +  RUSTC_BOOTSTRAP = true;

This is a special flag that tricks Rust into enabling experimental features that are only available in nightly versions.
https://doc.rust-lang.org/beta/unstable-book/compiler-environment-variables/RUSTC_BOOTSTRAP.html

I don't remember why I enabled it, so I will try rebuilding the package without it
