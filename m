From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] log4brains: init at 1.1.0
Date: Wed, 03 Sep 2025 22:20:23 +0000
Message-ID: <436597.rc2320348991@nixpkgs.nixlore.dev>
In-Reply-To: <436597.patch.4f65f55a3a67@nixpkgs.nixlore.dev>
References: <436597@nixpkgs.nixlore.dev> <436597.patch.4f65f55a3a67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436597#discussion_r2320348991
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/log4brains/package.nix b/pkgs/by-name/lo/log4brains/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "log4brains";
> +  version = "1.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "thomvaill";
> +    repo = "log4brains";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
