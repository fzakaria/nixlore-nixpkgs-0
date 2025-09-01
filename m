From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shira: init at 1.7.1-unstable-2025-08-31
Date: Mon, 01 Sep 2025 03:16:16 +0000
Message-ID: <439052.rc2312807857@nixpkgs.nixlore.dev>
In-Reply-To: <439052.patch.0173b5c7aebc@nixpkgs.nixlore.dev>
References: <439052@nixpkgs.nixlore.dev> <439052.patch.0173b5c7aebc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439052#discussion_r2312807857
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shira/package.nix b/pkgs/by-name/sh/shira/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  lib,
> +  python3,
> +  fetchFromGitHub,
> +}:
> +
> +python3.pkgs.buildPythonApplication {
> +  pname = "shira";
> +  version = "unstable-2025-08-31";

```suggestion
  version = "0-unstable-2025-08-31";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
