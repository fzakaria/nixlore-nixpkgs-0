From: "iynaix" <iynaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noctalia-shell: 4.5.0 -> 4.6.7, noctalia-qs: init at 0.0.9
Date: Tue, 10 Mar 2026 00:37:12 +0000
Message-ID: <495434.rc2908653297@nixpkgs.nixlore.dev>
In-Reply-To: <495434.rc2908430157@nixpkgs.nixlore.dev>
References: <495434@nixpkgs.nixlore.dev> <495434.rc2908430157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495434#discussion_r2908653297
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noctalia-qs/package.nix b/pkgs/by-name/no/noctalia-qs/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    (lib.cmakeBool "DISTRIBUTOR_DEBUGINFO_AVAILABLE" true)
> +    (lib.cmakeFeature "INSTALL_QML_PREFIX" qt6.qtbase.qtQmlPrefix)
> +    (lib.cmakeFeature "GIT_REVISION" "tag-v${finalAttrs.version}")
> +  ];
> +
> +  cmakeBuildType = "RelWithDebInfo";
> +  separateDebugInfo = true;
> +  dontStrip = false;

I'm not sure to be honest, I copied this from the quickshell package.
