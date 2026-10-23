From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] projectorrays: init at 0.2.0-unstable-2025-11-13
Date: Fri, 23 Oct 2026 21:08:54 +0000
Message-ID: <578005.rc4364249199@nixpkgs.nixlore.dev>
In-Reply-To: <578005.patch.a37e0fe2d45c@nixpkgs.nixlore.dev>
References: <578005@nixpkgs.nixlore.dev> <578005.patch.a37e0fe2d45c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578005#discussion_r4364249199
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/projectorrays/package.nix b/pkgs/by-name/pr/projectorrays/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  writeTextFile,
> +  runtimeShell,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  # Upstream's latest release is v0.2.0 from 2023-10-30.
> +  # (And it doesn't #include <cstdint> => doesn't build.)
> +  # However, master has quite recent commits.
> +  name = "projectorrays";

Please use `pname`+`version`
```suggestion
  # Upstream's latest release is v0.2.0 from 2023-10-30.
  # (And it doesn't #include <cstdint> => doesn't build.)
  # However, master has quite recent commits.
  pname = "projectorrays";
  version = "0.2.0-unstable-2025-11-13";
```
