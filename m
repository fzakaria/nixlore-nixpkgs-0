From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper, libswell: fix directory opening
Date: Sun, 23 Nov 2025 22:37:48 +0000
Message-ID: <464248.rc2554382737@nixpkgs.nixlore.dev>
In-Reply-To: <464248.patch.338e992ec33c@nixpkgs.nixlore.dev>
References: <464248@nixpkgs.nixlore.dev> <464248.patch.338e992ec33c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464248#discussion_r2554382737
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libswell/package.nix b/pkgs/by-name/li/libswell/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  gtk3,
> +  freetype,
> +  pkg-config,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "libswell";
> +  version = "unstable-2025-11-23";

```suggestion
  version = "0-unstable-2025-11-23";
```
