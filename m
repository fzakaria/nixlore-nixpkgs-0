From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwpe: init at 1.6.3
Date: Thu, 23 Jul 2026 21:12:18 +0000
Message-ID: <530667.rc3641420133@nixpkgs.nixlore.dev>
In-Reply-To: <530667.patch.6b1154e9c1b9@nixpkgs.nixlore.dev>
References: <530667@nixpkgs.nixlore.dev> <530667.patch.6b1154e9c1b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530667#discussion_r3641420133
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xw/xwpe/package.nix b/pkgs/by-name/xw/xwpe/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "xwpe";
> +  version = "1.6.3";
> +
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";

```suggestion
  src = fetchFromCodeberg {
```
