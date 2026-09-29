From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flatpak: 1.16.6 -> 1.16.7
Date: Tue, 29 Sep 2026 03:53:06 +0000
Message-ID: <552987.rc4129452256@nixpkgs.nixlore.dev>
In-Reply-To: <552987.patch.99b03419db11@nixpkgs.nixlore.dev>
References: <552987@nixpkgs.nixlore.dev> <552987.patch.99b03419db11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552987#discussion_r4129452256
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
> @@ -80,7 +81,7 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "flatpak";
> -  version = "1.16.6";
> +  version = "1.16.7";

```suggestion
  version = "1.16.6-unstable-2026-09-25";
```
as a matter of policy (https://github.com/NixOS/nixpkgs/tree/master/pkgs#versioning), we generally prefer not to manufacture our own versions that "look official", like 1.16.7. this is the standard versioning scheme for packages which we are not on an official release for.
