From: "salva09" <salva09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] COSMIC Stable 1.10.0
Date: Mon, 12 Oct 2026 23:57:52 +0000
Message-ID: <572347.rc4253382386@nixpkgs.nixlore.dev>
In-Reply-To: <572347.rc4241277156@nixpkgs.nixlore.dev>
References: <572347@nixpkgs.nixlore.dev> <572347.rc4241277156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572347#discussion_r4253382386
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-comp/package.nix b/pkgs/by-name/co/cosmic-comp/package.nix
> @@ -55,13 +57,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +  justFlags = [
> +    "--set"
> +    "prefix"
> +    (placeholder "out")
> +    "--set"
> +    "cargo-target-dir"
> +    "target/${stdenv.hostPlatform.rust.cargoShortTarget}"
>    ];

Thank you, I'm sorry I didn't see your comment earlier, github didn't notify me
