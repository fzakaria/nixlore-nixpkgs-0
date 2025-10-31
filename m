From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-doc2readme: init at 0.7.3
Date: Fri, 31 Oct 2025 16:22:43 +0000
Message-ID: <431108.rc2482000302@nixpkgs.nixlore.dev>
In-Reply-To: <431108.patch.0132554da70b@nixpkgs.nixlore.dev>
References: <431108@nixpkgs.nixlore.dev> <431108.patch.0132554da70b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431108#discussion_r2482000302
X-GitHub-Login: kachick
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

**suggestion (non-blocking)**:

I suggest adding `meta.platforms`.

(I haven't confirmed whether upstream officially supports macOS and Windows. Especially, the [documentation about Windows](https://github.com/msrd0/cargo-doc2readme/blob/58b8d65548f4059e418df7a1dded46bc88af859f/README.md?plain=1#L19) seems to be removed in the latest Codeberg.)
