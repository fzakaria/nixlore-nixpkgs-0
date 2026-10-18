From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-doc2readme: init at 0.7.3
Date: Sun, 18 Oct 2026 22:09:43 +0000
Message-ID: <431108.rc4308976802@nixpkgs.nixlore.dev>
In-Reply-To: <431108.rc2482000302@nixpkgs.nixlore.dev>
References: <431108@nixpkgs.nixlore.dev> <431108.rc2482000302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431108#discussion_r4308976802
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-doc2readme/package.nix b/pkgs/by-name/ca/cargo-doc2readme/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +      to display on Codeberg, GitHub or crates.io, containing the
> +      rustdoc comments from your code.
> +    '';
> +    homepage = "https://codeberg.org/msrd0/cargo-doc2readme";
> +    changelog = "https://codeberg.org/msrd0/cargo-doc2readme/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ yiyu ];
> +    mainProgram = "cargo-doc2readme";

`buildRustPackage` already defaults `meta.platforms` to the platforms rustc supports, so I've left it unset.
