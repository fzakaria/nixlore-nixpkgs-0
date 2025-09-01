From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perf: clean up, fix compliance issue
Date: Mon, 01 Sep 2025 15:41:42 +0000
Message-ID: <439229.rc2314254158@nixpkgs.nixlore.dev>
In-Reply-To: <439229.patch.4e7b9f82a42f@nixpkgs.nixlore.dev>
References: <439229@nixpkgs.nixlore.dev> <439229.patch.4e7b9f82a42f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439229#discussion_r2314254158
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/systemtap-unwrapped/package.nix b/pkgs/by-name/sy/systemtap-unwrapped/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    python3.pkgs.setuptools
> +  ];
> +  buildInputs = [
> +    elfutils
> +    gettext
> +    python3
> +  ];
> +  enableParallelBuilding = true;

Shouldn't this get a meta?
