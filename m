From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltfs: init at 2.4.8.3-10521
Date: Wed, 14 Jan 2026 07:16:11 +0000
Message-ID: <479735.rc2689244073@nixpkgs.nixlore.dev>
In-Reply-To: <479735.rc2688443267@nixpkgs.nixlore.dev>
References: <479735@nixpkgs.nixlore.dev> <479735.rc2688443267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479735#discussion_r2689244073
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lt/ltfs/package.nix b/pkgs/by-name/lt/ltfs/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    libuuid
> +    (python3.withPackages (ps: with ps; [ xattr ]))
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Reference implementation of the LTFS format Spec for stand alone tape drive.";

Done
