From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: update pinned; ci/update-pinned.sh: 2 misc improvements
Date: Mon, 08 Jun 2026 23:54:36 +0000
Message-ID: <529691.rc3377014156@nixpkgs.nixlore.dev>
In-Reply-To: <529691.patch.1f9448d9d746@nixpkgs.nixlore.dev>
References: <529691@nixpkgs.nixlore.dev> <529691.patch.1f9448d9d746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529691#discussion_r3377014156
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/pinned.json b/ci/pinned.json
> @@ -9,9 +9,9 @@
>        },
>        "branch": "nixpkgs-unstable",
>        "submodules": false,
> -      "revision": "02f3fa0374fa13707d42d55d58ecc76b091f223c",
> -      "url": "https://github.com/NixOS/nixpkgs/archive/02f3fa0374fa13707d42d55d58ecc76b091f223c.tar.gz",
> -      "hash": "0z8d33c5g0gk9a74ppqq77npisf9xx9c8ai9isxa2hyjx4lv1pki"
> +      "revision": "cbb5cf358f50aa6acc9efd6113b7bcfbc352cd73",

This pulls in nixfmt 1.3.1 for example:
- https://github.com/NixOS/nixfmt/releases/tag/v1.3.0
- https://github.com/NixOS/nixfmt/releases/tag/v1.3.1
