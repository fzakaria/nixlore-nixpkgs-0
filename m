From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] genoffice: init at 0.12.29
Date: Mon, 09 Nov 2026 20:56:00 +0000
Message-ID: <578113.rc4517877705@nixpkgs.nixlore.dev>
In-Reply-To: <578113.patch.a21756b1c24f@nixpkgs.nixlore.dev>
References: <578113@nixpkgs.nixlore.dev> <578113.patch.a21756b1c24f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578113#discussion_r4517877705
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/genoffice/package.nix b/pkgs/by-name/ge/genoffice/package.nix
> @@ -0,0 +1,176 @@
> [...]
> +
> +  npmDepsFetcherVersion = 2;
> +  npmBuildScript = "build:all";
> +  postBuild = ''
> +    mkdir -p node_modules/electron/dist
> +
> +    ln -s \
> +      ${electron_43}/libexec/electron/LICENSES.chromium.html \

We really cannot use 44?
