From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtk: init at 0.22.2
Date: Sat, 14 Mar 2026 11:05:22 +0000
Message-ID: <494610.rc2935124597@nixpkgs.nixlore.dev>
In-Reply-To: <494610.patch.9d3d4ab30122@nixpkgs.nixlore.dev>
References: <494610@nixpkgs.nixlore.dev> <494610.patch.9d3d4ab30122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494610#discussion_r2935124597
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtk/package.nix b/pkgs/by-name/rt/rtk/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    sqlite
> +  ];
> +
> +  preCheck = ''
> +    export HOME=$(mktemp -d)

Use `writableTmpDirAsHomeHook`
