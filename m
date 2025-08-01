From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plutofilter: init at 0-unstable-2025-08-02
Date: Fri, 01 Aug 2025 03:50:02 +0000
Message-ID: <427946.rc2246837833@nixpkgs.nixlore.dev>
In-Reply-To: <427946.patch.57df5a70f177@nixpkgs.nixlore.dev>
References: <427946@nixpkgs.nixlore.dev> <427946.patch.57df5a70f177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427946#discussion_r2246837833
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plutofilter/package.nix b/pkgs/by-name/pl/plutofilter/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    hash = "sha256-RgpzNOjy9FV0e5jgNz46Ueb7xLNoWHsX+mSG/LUNtX4=";
> +  };
> +
> +  outputs = [
> +    "out"
> +    "dev"
> +  ];
> +

```suggestion

strictDeps = true;

```
