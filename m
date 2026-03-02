From: "iynaix" <iynaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noctalia-shell: 4.5.0 -> 4.6.7, noctalia-qs: init at 0.0.9
Date: Mon, 02 Mar 2026 23:56:33 +0000
Message-ID: <495434.rc2875326629@nixpkgs.nixlore.dev>
In-Reply-To: <495434.rc2872255687@nixpkgs.nixlore.dev>
References: <495434@nixpkgs.nixlore.dev> <495434.rc2872255687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495434#discussion_r2875326629
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noctalia-qs/package.nix b/pkgs/by-name/no/noctalia-qs/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    (lib.cmakeFeature "INSTALL_QML_PREFIX" qt6.qtbase.qtQmlPrefix)
> +    (lib.cmakeFeature "GIT_REVISION" "tag-v${finalAttrs.version}")
> +  ];
> +
> +  cmakeBuildType = "RelWithDebInfo";
> +  separateDebugInfo = true;
> +  dontStrip = false;
> +

I've added it. Isn't this the default behaviour of r-ryantm? I see a lot of packages without this that seem to be updating fine.
