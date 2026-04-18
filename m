From: "taylorhoward92" <taylorhoward92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Sat, 18 Apr 2026 10:50:07 +0000
Message-ID: <505237.rc3105026885@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.0d31df23a3d4@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.0d31df23a3d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r3105026885
X-GitHub-Login: taylorhoward92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-common/package.nix b/pkgs/by-name/gz/gz-common/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +  passthru = {
> +    tests.pkg-config = testers.hasPkgConfigModules {
> +      package = finalAttrs.finalPackage;
> +    };
> +    updateScript = nix-update-script {
> +      extraArgs = [ "--version-regex=${versionPrefix}_([\\d\\.]+)" ];
> +    };
> +  };

Sorry I'm not really sure what you mean? I have added a similar `passthru` for each package.
