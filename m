From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] loops-server: init at 1.0.0-beta.14; nixos/loops-server: init
Date: Wed, 12 Aug 2026 11:54:29 +0000
Message-ID: <548899.rc3766143116@nixpkgs.nixlore.dev>
In-Reply-To: <548899.patch.62badd8edbf9@nixpkgs.nixlore.dev>
References: <548899@nixpkgs.nixlore.dev> <548899.patch.62badd8edbf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548899#discussion_r3766143116
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/loops-server/package.nix b/pkgs/by-name/lo/loops-server/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Federated short video sharing platform";
> +    changelog = "https://github.com/joinloops/loops-server/releases/tag/v${finalAttrs.version}";
> +    homepage = "https://joinloops.org";
> +    license = lib.licenses.agpl3Only;
> +    maintainers = [ lib.maintainers.onny ];

teams = [ lib.teams.ngi ]
