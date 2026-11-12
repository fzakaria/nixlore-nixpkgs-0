From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goldfish: init at 18.11.51
Date: Thu, 12 Nov 2026 12:45:26 +0000
Message-ID: <576213.rc4550590875@nixpkgs.nixlore.dev>
In-Reply-To: <576213.patch.f1c47895e42f@nixpkgs.nixlore.dev>
References: <576213@nixpkgs.nixlore.dev> <576213.patch.f1c47895e42f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576213#discussion_r4550590875
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goldfish/package.nix b/pkgs/by-name/go/goldfish/package.nix
> @@ -0,0 +1,183 @@
> [...]
> +    description = "Scheme interpreter with a Python-like standard library";
> +    longDescription = ''
> +      Goldfish Scheme is an R7RS-small compatible Scheme interpreter built on
> +      top of the S7 Scheme engine. It ships a Python-like standard library,
> +      including modules for JSON, HTTP, subprocesses, hashing and Go-style
> +      concurrency, together with an interactive REPL.
> +    '';
> +    changelog = "https://github.com/MoganLab/goldfish/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/MoganLab/goldfish/releases/tag/${finalAttrs.src.tag}";
```
