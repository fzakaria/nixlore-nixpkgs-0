From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obj2voxel: init at 1.3.4
Date: Sun, 17 Dec 2023 14:15:52 +0000
Message-ID: <254299.rc1429172810@nixpkgs.nixlore.dev>
In-Reply-To: <254299.patch.ad3ba37b20ae@nixpkgs.nixlore.dev>
References: <254299@nixpkgs.nixlore.dev> <254299.patch.ad3ba37b20ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254299#discussion_r1429172810
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obj2voxel/package.nix b/pkgs/by-name/ob/obj2voxel/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "obj2voxel";
> +  version = "1.3.4";
> +
> +  src = (
> +    fetchFromGitHub {
> +      owner = "Eisenwave";
> +      repo = finalAttrs.pname;

```suggestion
      repo = "obj2voxel";
```
If we append something to pname, that would no longer be true
