From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-multipart: add patches for CVE-2026-40347
Date: Thu, 23 Apr 2026 19:57:37 +0000
Message-ID: <512853.rc3133449602@nixpkgs.nixlore.dev>
In-Reply-To: <512853.patch.abc2771fc98a@nixpkgs.nixlore.dev>
References: <512853@nixpkgs.nixlore.dev> <512853.patch.abc2771fc98a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512853#discussion_r3133449602
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-multipart/default.nix b/pkgs/development/python-modules/python-multipart/default.nix
> @@ -27,6 +28,15 @@ buildPythonPackage (finalAttrs: {
>      hash = "sha256-UegnwGxiXQalbp18t1dl2JOQH6BY975cpBa9uo3SOuk=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "CVE-2026-24486-part-1.patch";

```suggestion
      name = "CVE-2026-40347-part-1.patch";
```
