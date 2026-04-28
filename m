From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedpl: init at 2022.11.1
Date: Tue, 28 Apr 2026 19:35:20 +0000
Message-ID: <513438.rc3156697303@nixpkgs.nixlore.dev>
In-Reply-To: <513438.rc3143150000@nixpkgs.nixlore.dev>
References: <513438@nixpkgs.nixlore.dev> <513438.rc3143150000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513438#discussion_r3156697303
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onedpl/package.nix b/pkgs/by-name/on/onedpl/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  ];
> +
> +  # Build times for the tests are excessive
> +  # and to be truly meaningful, they'd require a GPU
> +  doCheck = false;
> +
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [ "--version-regex 'oneDPL-(.*)-release'" ];

Thanks! It was a bad habbit I changed in other packages but forgot to do for this PR.
