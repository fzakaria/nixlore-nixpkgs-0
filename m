From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qemu-qmp: init at 0.0.3
Date: Wed, 27 Aug 2025 14:26:07 +0000
Message-ID: <437531.rc2304102839@nixpkgs.nixlore.dev>
In-Reply-To: <437531.patch.7aa0280e7e0f@nixpkgs.nixlore.dev>
References: <437531@nixpkgs.nixlore.dev> <437531.patch.7aa0280e7e0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437531#discussion_r2304102839
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qemu-qmp/default.nix b/pkgs/development/python-modules/qemu-qmp/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    description = "An asyncio library for communicating with QEMU Monitor Protocol (“QMP”) servers";
> +    # no changelog, included in the README of the homepage
> +    homepage = "https://gitlab.com/qemu-project/python-qemu-qmp";
> +    license = lib.licenses.lgpl2Only;
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];

why limit to linux, and only these two arches?
