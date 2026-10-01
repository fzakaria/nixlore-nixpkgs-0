From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xpraWithNvenc: fix build, remove cudatoolkit; add nv-codec-headers-13
Date: Thu, 01 Oct 2026 10:07:30 +0000
Message-ID: <567893.rc4154216078@nixpkgs.nixlore.dev>
In-Reply-To: <567893.patch.f826e9e64469@nixpkgs.nixlore.dev>
References: <567893@nixpkgs.nixlore.dev> <567893.patch.f826e9e64469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567893#discussion_r4154216078
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xp/xpra/package.nix b/pkgs/by-name/xp/xpra/package.nix
> @@ -105,7 +105,9 @@ in
>  effectiveBuildPythonApplication rec {
>    pname = "xpra";
>    version = "6.5.4";
> -  format = "setuptools";
> +  pyproject = true;
> +

```suggestion
```
turbo nit
