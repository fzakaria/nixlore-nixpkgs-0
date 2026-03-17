From: "esteve" <esteve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vcs2l: init at 1.1.7. vcstool: drop
Date: Tue, 17 Mar 2026 20:13:24 +0000
Message-ID: <499630.rc2949325597@nixpkgs.nixlore.dev>
In-Reply-To: <499630.rc2949132201@nixpkgs.nixlore.dev>
References: <499630@nixpkgs.nixlore.dev> <499630.rc2949132201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499630#discussion_r2949325597
X-GitHub-Login: esteve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vcs2l/package.nix b/pkgs/by-name/vc/vcs2l/package.nix
> @@ -39,12 +40,17 @@ buildPythonApplication (finalAttrs: {
>  
>    doCheck = false; # requires network
>  
> -  pythonImportsCheck = [ "vcstool" ];
> +  pythonImportsCheck = [ "vcs2l" ];
> +
> +  passthru.updateScript = nix-update-script { };

Thanks, removed in 28832edb61c003d5da2f7d165bd9f3a989d4c979
