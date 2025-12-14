From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svt-vp9: init at 0.3.1
Date: Sun, 14 Dec 2025 09:56:04 +0000
Message-ID: <467448.rc2616886403@nixpkgs.nixlore.dev>
In-Reply-To: <467448.patch.89d7403e6128@nixpkgs.nixlore.dev>
References: <467448@nixpkgs.nixlore.dev> <467448.patch.89d7403e6128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467448#discussion_r2616886403
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/svt-vp9/package.nix b/pkgs/by-name/sv/svt-vp9/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    yasm
> +  ];
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [ "--version=branch" ];

Are you going to update to unstable version?
