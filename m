From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.40.02 -> 6.40.04
Date: Tue, 01 Sep 2026 07:16:48 +0000
Message-ID: <558633.rc3901664928@nixpkgs.nixlore.dev>
In-Reply-To: <558633.patch.e48297178f04@nixpkgs.nixlore.dev>
References: <558633@nixpkgs.nixlore.dev> <558633.patch.e48297178f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558633#discussion_r3901664928
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/root/package.nix b/pkgs/by-name/ro/root/package.nix
> @@ -64,7 +64,8 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    src = fetchurl {
>      url = "https://root.cern.ch/download/root_v${finalAttrs.version}.source.tar.gz";
> -    hash = "sha256-9jHuvuPb6hKPFBX0t4T16DY3orQxGTvOdfEDhfce/FY=";
> +    # upstream replaced the 6.40.04 tarball in place

```suggestion
```
I'd remove this line. The context is in this PR.
