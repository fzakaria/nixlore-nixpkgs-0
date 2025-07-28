From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] framework-led-matrix-monitor: init at 1.0.0
Date: Mon, 28 Jul 2025 05:08:29 +0000
Message-ID: <428617.rc2234711332@nixpkgs.nixlore.dev>
In-Reply-To: <428617.patch.43485b34f6e3@nixpkgs.nixlore.dev>
References: <428617@nixpkgs.nixlore.dev> <428617.patch.43485b34f6e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428617#discussion_r2234711332
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/framework-led-matrix-monitor/package.nix b/pkgs/by-name/fr/framework-led-matrix-monitor/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  python3Packages,
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "framework-led-matrix-monitor";
> +  version = "1.0.0";

```suggestion
  version = "1.0.0-unstable-2025-07-28";
```
and the version will need to change to this
