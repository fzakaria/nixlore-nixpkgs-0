From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snmalloc: init at 0.7.4
Date: Mon, 16 Mar 2026 13:56:30 +0000
Message-ID: <500360.rc2940548068@nixpkgs.nixlore.dev>
In-Reply-To: <500360.patch.1b3b41288caf@nixpkgs.nixlore.dev>
References: <500360@nixpkgs.nixlore.dev> <500360.patch.1b3b41288caf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500360#discussion_r2940548068
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snmalloc/package.nix b/pkgs/by-name/sn/snmalloc/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  version = "0.7.3";
> +  src = fetchFromGitHub {
> +    owner = "microsoft";
> +    repo = "snmalloc";
> +    rev = finalAttrs.version;
> +    sha256 = "sha256-G3bIH50HVfRqJaSEHSE3elAAlWAQmS0lvnVq8g42yxw=";
> +  };
> +

```suggestion

  outputs = ["out" "dev"];

  strictDeps = true;
  __structuredAttrs = true;

```
