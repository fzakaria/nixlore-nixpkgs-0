From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libutempter: 1.2.1 -> 1.2.3
Date: Wed, 15 Apr 2026 12:32:09 +0000
Message-ID: <510221.rc3086434999@nixpkgs.nixlore.dev>
In-Reply-To: <510221.patch.face395a6ffc@nixpkgs.nixlore.dev>
References: <510221@nixpkgs.nixlore.dev> <510221.patch.face395a6ffc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510221#discussion_r3086434999
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libutempter/package.nix b/pkgs/by-name/li/libutempter/package.nix
> @@ -1,35 +1,57 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://ftp.altlinux.org/pub/people/ldv/utempter/libutempter-${finalAttrs.version}.tar.gz";
> -    sha256 = "sha256-ln/vNy85HeUBhDrYdXDGz12r2WUfAPF4MJD7wSsqNMs=";
> +  src = fetchFromGitHub {
> +    owner = "altlinux";
> +    repo = "libutempter";
> +    rev = "${finalAttrs.version}-alt1";

```suggestion
    tag = "${finalAttrs.version}-alt1";
```
