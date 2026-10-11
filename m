From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] base91: 0.1.0 -> 0.3.2
Date: Sun, 11 Oct 2026 19:59:06 +0000
Message-ID: <504523.rc4243004277@nixpkgs.nixlore.dev>
In-Reply-To: <504523.patch.81d01f3e6c99@nixpkgs.nixlore.dev>
References: <504523@nixpkgs.nixlore.dev> <504523.patch.81d01f3e6c99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504523#discussion_r4243004277
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/base91/package.nix b/pkgs/by-name/ba/base91/package.nix
> @@ -1,38 +1,68 @@
> [...]
> +      (base64: 33%). It reads and writes Joachim Henke's basE91 format, as
> +      the original C tool does. It also offers a fixed-width variant of the
> +      format (--simd), designed for SIMD instructions: with SSE4.1, AVX2 or
> +      NEON, it encodes and decodes at several GiB/s. b91enc and b91dec are
> +      the encoder and decoder under their traditional names.
> +    '';
>      homepage = "https://github.com/douzebis/base91";
> +    changelog = "https://github.com/douzebis/base91/blob/${finalAttrs.src.rev}/CHANGELOG.md";

because we replaced `rev` -> `tag`
```suggestion
    changelog = "https://github.com/douzebis/base91/blob/${finalAttrs.src.tag}/CHANGELOG.md";
```
