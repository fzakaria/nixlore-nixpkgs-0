From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libutempter: 1.2.1 -> 1.2.3
Date: Wed, 15 Apr 2026 12:32:49 +0000
Message-ID: <510221.rc3086438949@nixpkgs.nixlore.dev>
In-Reply-To: <510221.patch.face395a6ffc@nixpkgs.nixlore.dev>
References: <510221@nixpkgs.nixlore.dev> <510221.patch.face395a6ffc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510221#discussion_r3086438949
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libutempter/package.nix b/pkgs/by-name/li/libutempter/package.nix
> @@ -1,35 +1,57 @@
> [...]
> +      url = "https://github.com/altlinux/libutempter/commit/717116b93d496a19f7f8abf8702517de0053f66e.patch";
> +      hash = "sha256-4YaxgbORNm+rlp0YzYKj5a7/zJl1dxo72i/Rei9qulg=";
> +    })
> +    (fetchpatch {
> +      name = "Makefile-add-STATIC-and-DYNAMIC-build-variables.patch";
> +      url = "https://github.com/altlinux/libutempter/commit/fe256f79a66e1098707dd1e5b79ed4920d7a13c4.patch";
> +      hash = "sha256-FDrNvAYMkJo5YVYoRwt+ua9RwuZ+YCRRwecaxn/VjKw=";
> +    })

https://github.com/altlinux/libutempter/pull/9

Please vendor the unmerged patch
