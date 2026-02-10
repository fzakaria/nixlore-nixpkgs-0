From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diskgraph: init at 0-unstable-2025-11-13
Date: Tue, 10 Feb 2026 10:59:45 +0000
Message-ID: <488944.rc2787278942@nixpkgs.nixlore.dev>
In-Reply-To: <488944.patch.c3e8209d5909@nixpkgs.nixlore.dev>
References: <488944@nixpkgs.nixlore.dev> <488944.patch.c3e8209d5909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488944#discussion_r2787278942
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diskgraph/package.nix b/pkgs/by-name/di/diskgraph/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "diskgraph";
> +  version = "unstable-2025-11-13";

```suggestion
  version = "0-unstable-2025-11-13";
```
For new packages, the version must start with a digit.
