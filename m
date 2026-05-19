From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] accurse: init at 0.1.0-unstable-2025-02-16
Date: Tue, 19 May 2026 13:41:11 +0000
Message-ID: <521933.rc3266742696@nixpkgs.nixlore.dev>
In-Reply-To: <521933.patch.8943a0798fdc@nixpkgs.nixlore.dev>
References: <521933@nixpkgs.nixlore.dev> <521933.patch.8943a0798fdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521933#discussion_r3266742696
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/accurse/package.nix b/pkgs/by-name/ac/accurse/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  lib,
> +  python3Packages,
> +  fetchFromGitHub,
> +  librsvg,
> +  xcursorgen,
> +}:
> +
> +python3Packages.buildPythonApplication rec {

unused rec
```suggestion
python3Packages.buildPythonApplication {
```
