From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] relibc: init
Date: Fri, 09 Jan 2026 15:01:21 +0000
Message-ID: <475237.rc2676516942@nixpkgs.nixlore.dev>
In-Reply-To: <475237@nixpkgs.nixlore.dev>
References: <475237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475237#discussion_r2676516942
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/redox-os/relibc/default.nix b/pkgs/os-specific/redox-os/relibc/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  rust-cbindgen,
> +  expect,
> +  stdenv,
> +  fetchFromGitLab,
> +}:
> +rustPlatform.buildRustPackage {
> +  pname = "relibc";
> +  version = "0.2.5";

```suggestion
  version = "0.2.5-unstable-2025-12-29";
```
