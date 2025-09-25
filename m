From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubase: init at 0-unstable-2024-03-07
Date: Thu, 25 Sep 2025 13:18:31 +0000
Message-ID: <445994.rc2379059118@nixpkgs.nixlore.dev>
In-Reply-To: <445994.rc2378561437@nixpkgs.nixlore.dev>
References: <445994@nixpkgs.nixlore.dev> <445994.rc2378561437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445994#discussion_r2379059118
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ub/ubase/package.nix b/pkgs/by-name/ub/ubase/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  };
> +
> +  strictDeps = true;
> +  enableParallelBuilding = true;
> +
> +  buildInputs = [ libxcrypt ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];

Yes now I understand that and I see that placeholder is better there. A newbie mistake :slightly_smiling_face:.
