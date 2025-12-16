From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy: remove explicit darwin minimum SDK
Date: Tue, 16 Dec 2025 20:06:38 +0000
Message-ID: <471446.rc2624583923@nixpkgs.nixlore.dev>
In-Reply-To: <471446.patch.b92751652ea0@nixpkgs.nixlore.dev>
References: <471446@nixpkgs.nixlore.dev> <471446.patch.b92751652ea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471446#discussion_r2624583923
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/pypy/default.nix b/pkgs/development/interpreters/python/pypy/default.nix
> @@ -171,6 +171,11 @@ stdenv.mkDerivation rec {
>        inherit (sqlite) out dev;
>        libsqlite = "${sqlite.out}/lib/libsqlite3${stdenv.hostPlatform.extensions.sharedLibrary}";
>      })
> +
> +    # PyPy sets an explicit minimum SDK version for darwin that is much older
> +    # than what we we default to on nixpkgs.

```suggestion
    # than what we default to on nixpkgs.
```
