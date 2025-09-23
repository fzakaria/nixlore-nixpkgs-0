From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warcit: init at unstable-2024-11-28
Date: Tue, 23 Sep 2025 06:06:09 +0000
Message-ID: <445398.rc2371252108@nixpkgs.nixlore.dev>
In-Reply-To: <445398.patch.d7e5cf97c058@nixpkgs.nixlore.dev>
References: <445398@nixpkgs.nixlore.dev> <445398.patch.d7e5cf97c058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445398#discussion_r2371252108
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warcit/package.nix b/pkgs/by-name/wa/warcit/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  lib,
> +  python3,
> +  fetchFromGitHub,
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "warcit";
> +  version = "unstable-2024-11-28";

```suggestion
  version = "0.4.0-unstable-2024-11-28";
```
