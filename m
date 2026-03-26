From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] ghgrab: init at 1.1.0
Date: Thu, 26 Mar 2026 19:47:53 +0000
Message-ID: <503680.rc2997313761@nixpkgs.nixlore.dev>
In-Reply-To: <503680.rc2993595301@nixpkgs.nixlore.dev>
References: <503680@nixpkgs.nixlore.dev> <503680.rc2993595301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503680#discussion_r2997313761
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghgrab/package.nix b/pkgs/by-name/gh/ghgrab/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  ];
> +
> +  meta = {
> +    changelog = "https://github.com/abhixdd/ghgrab/releases/tag/v${finalAttrs.version}";
> +    description = "Simple, pretty terminal tool that lets you search and download files from GitHub without leaving your CLI";
> +    homepage = "https://github.com/abhixdd/ghgrab";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ phanirithvij ];

The bot checks your maintainer status on the _target_ branch. In this case, you were a ghgrab maintainer on master and in this PR, but you were not yet its maintainer on `release-25.11`.
