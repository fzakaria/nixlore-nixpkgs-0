From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-firewall-tool: set pname and version
Date: Sun, 07 Jun 2026 13:17:01 +0000
Message-ID: <529127.rc3369408508@nixpkgs.nixlore.dev>
In-Reply-To: <529127.patch.45da54d89d2b@nixpkgs.nixlore.dev>
References: <529127@nixpkgs.nixlore.dev> <529127.patch.45da54d89d2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529127#discussion_r3369408508
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-firewall-tool/package.nix b/pkgs/by-name/ni/nixos-firewall-tool/package.nix
> @@ -7,8 +7,8 @@
>  }:
>  
>  stdenvNoCC.mkDerivation {
> -  name = "nixos-firewall-tool";
> -
> +  pname = "nixos-firewall-tool";
> +  version = "1.0.0";

How about

```suggestion
  version = lib.trivial.release;
```
?
