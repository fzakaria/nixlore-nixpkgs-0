From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fava-dashboards: init at 0.0.0.dev20250929
Date: Fri, 29 Aug 2025 22:24:29 +0000
Message-ID: <432770.rc2311457857@nixpkgs.nixlore.dev>
In-Reply-To: <432770.patch.5c4d97ee49ef@nixpkgs.nixlore.dev>
References: <432770@nixpkgs.nixlore.dev> <432770.patch.5c4d97ee49ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432770#discussion_r2311457857
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fava-dashboards/default.nix b/pkgs/development/python-modules/fava-dashboards/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    hatch-vcs
> +    hatchling
> +  ];
> +
> +  doCheck = false;

Comment why it's disabled
