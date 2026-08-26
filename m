From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tooi: init at 0.27.0; textual-fspicker: init at 1.0.0
Date: Wed, 26 Aug 2026 21:27:42 +0000
Message-ID: <556810.rc3866866783@nixpkgs.nixlore.dev>
In-Reply-To: <556810.patch.d584ddaa2691@nixpkgs.nixlore.dev>
References: <556810@nixpkgs.nixlore.dev> <556810.patch.d584ddaa2691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556810#discussion_r3866866783
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tooi/package.nix b/pkgs/by-name/to/tooi/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  python3Packages,
> +}:
> +
> +python3Packages.buildPythonApplication (finalAttrs: {
> +  pname = "tooi";
> +  version = "0.27.0";
> +  pyproject = true;
> +

```suggestion
__structuredAttrs = true;
```
