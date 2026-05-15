From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.r8127: init at 11.015.00
Date: Fri, 15 May 2026 15:35:35 +0000
Message-ID: <520140.rc3249282819@nixpkgs.nixlore.dev>
In-Reply-To: <520140.patch.6365bfda8917@nixpkgs.nixlore.dev>
References: <520140@nixpkgs.nixlore.dev> <520140.patch.6365bfda8917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520140#discussion_r3249282819
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/r8127/default.nix b/pkgs/os-specific/linux/r8127/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "r8127";
> +  version = "11.015.00";
> +
> +  src = fetchFromGitHub {
> +    owner = "openwrt";
> +    repo = "rtl8127";
> +    rev = "refs/tags/${version}";

```suggestion
    tag = finalAttrs.version;
```
