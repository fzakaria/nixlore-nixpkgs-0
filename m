From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update references to `nixfmt-rfc-style` to `treefmt`
Date: Wed, 04 Feb 2026 11:40:04 +0000
Message-ID: <486664.rc2763573332@nixpkgs.nixlore.dev>
In-Reply-To: <486664.patch.2b115ef0cc14@nixpkgs.nixlore.dev>
References: <486664@nixpkgs.nixlore.dev> <486664.patch.2b115ef0cc14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486664#discussion_r2763573332
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -2136,7 +2136,7 @@ The following rules are desired to be respected:
>  * `pythonImportsCheck` is set. This is still a good smoke test even if `pytestCheckHook` is set.
>  * `meta.platforms` takes the default value in many cases.
>    It does not need to be set explicitly unless the package requires a specific platform.
> -* The file is formatted with `nixfmt-rfc-style`.
> +* The file is formatted with `nix-shell --run treefmt`.

```suggestion
* The file is formatted correctly (e.g., `nix-shell --run treefmt`).
```
