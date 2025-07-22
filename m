From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oss-rebuild: init at 0-unstable-2025-07-22
Date: Tue, 22 Jul 2025 07:12:00 +0000
Message-ID: <427360.rc2221452058@nixpkgs.nixlore.dev>
In-Reply-To: <427360.patch.c787ce457ac8@nixpkgs.nixlore.dev>
References: <427360@nixpkgs.nixlore.dev> <427360.patch.c787ce457ac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427360#discussion_r2221452058
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/oss-rebuild/package.nix b/pkgs/by-name/os/oss-rebuild/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "oss-rebuild";
> +  version = "unstable-2025-07-22";

```suggestion
  version = "0-unstable-2025-07-22";
```
if there's no versioning, use zero
