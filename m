From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emgucv: init at 4.13.0, uvtools: init at 7.0.3
Date: Mon, 12 Oct 2026 22:46:48 +0000
Message-ID: <565611.rc4253004908@nixpkgs.nixlore.dev>
In-Reply-To: <565611.patch.d7f605a5aea0@nixpkgs.nixlore.dev>
References: <565611@nixpkgs.nixlore.dev> <565611.patch.d7f605a5aea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565611#discussion_r4253004908
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emgucv/package.nix b/pkgs/by-name/em/emgucv/package.nix
> @@ -0,0 +1,246 @@
> [...]
> +  cmakeFlags = [
> +    (lib.cmakeBool "BUILD_SHARED_LIBS" false)
> +    (lib.cmakeBool "CMAKE_POSITION_INDEPENDENT_CODE" true)
> +    (lib.cmakeFeature "CMAKE_CXX_STANDARD" "17")
> +    (lib.cmakeBool "EMGU_CV_WITH_FREETYPE" false)
> +    (lib.cmakeBool "EMGU_CV_WITH_TESSERACT" false)
> +    # Skip the managed assemblies, which are consumed from NuGet instead and
> +    # would need a .NET SDK with network access to build.

```suggestion
    # Skip the managed assemblies, which are consumed from NuGet instead
```
