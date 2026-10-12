From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emgucv: init at 4.13.0, uvtools: init at 7.0.3
Date: Mon, 12 Oct 2026 22:47:34 +0000
Message-ID: <565611.rc4253009127@nixpkgs.nixlore.dev>
In-Reply-To: <565611.patch.d7f605a5aea0@nixpkgs.nixlore.dev>
References: <565611@nixpkgs.nixlore.dev> <565611.patch.d7f605a5aea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565611#discussion_r4253009127
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emgucv/package.nix b/pkgs/by-name/em/emgucv/package.nix
> @@ -0,0 +1,246 @@
> [...]
> +    (lib.cmakeBool "WITH_TIFF" true)
> +    (lib.cmakeBool "WITH_WEBP" true)
> +    (lib.cmakeBool "WITH_EIGEN" true)
> +
> +    # OpenCV falls back to a vendored copy of Jasper when OpenJPEG is disabled.
> +    (lib.cmakeBool "WITH_JASPER" false)
> +    # Only used by the dnn module, which the mini profile leaves out. Keeping
> +    # it on builds OpenCV's vendored protobuf for nothing.

```suggestion
    # Only used by the dnn module, which the mini profile leaves out
```
