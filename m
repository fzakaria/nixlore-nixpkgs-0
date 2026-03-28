From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] penelope: fixed binary name
Date: Sat, 28 Mar 2026 23:29:05 +0000
Message-ID: <504533.rc3005466171@nixpkgs.nixlore.dev>
In-Reply-To: <504533.patch.c34e6d4b5131@nixpkgs.nixlore.dev>
References: <504533@nixpkgs.nixlore.dev> <504533.patch.c34e6d4b5131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504533#discussion_r3005466171
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/penelope/package.nix b/pkgs/by-name/pe/penelope/package.nix
> @@ -33,7 +27,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
>      changelog = "https://github.com/brightio/penelope/releases/tag/${finalAttrs.src.tag}";
>      license = lib.licenses.gpl3Only;

```suggestion
    license = lib.licenses.gpl3Plus;
```

Technically not in the scope of this PR, but mind fixing the license?

https://github.com/brightio/penelope/blob/v0.19.1/pyproject.toml#L12
