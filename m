From: "orzklv" <orzklv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] e-imzo-manager: init at 0.1.1
Date: Sat, 16 Aug 2025 12:51:54 +0000
Message-ID: <433895.rc2280420819@nixpkgs.nixlore.dev>
In-Reply-To: <433895.rc2280405708@nixpkgs.nixlore.dev>
References: <433895@nixpkgs.nixlore.dev> <433895.rc2280405708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433895#discussion_r2280420819
X-GitHub-Login: orzklv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/e-/e-imzo-manager/package.nix b/pkgs/by-name/e-/e-imzo-manager/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    polkit
> +  ];
> +
> +  propagatedUserEnvPkgs = [ polkit ];
> +
> +  postInstall = ''
> +    gappsWrapperArgs+=(
> +      --prefix PATH : ${lib.makeBinPath finalAttrs.propagatedUserEnvPkgs}

Done! Thank you very much!
