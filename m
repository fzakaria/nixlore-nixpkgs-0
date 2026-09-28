From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Mon, 28 Sep 2026 07:03:37 +0000
Message-ID: <505237.rc4119408250@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.93b227b55883@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.93b227b55883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4119408250
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gz-math/default.nix b/pkgs/development/python-modules/gz-math/default.nix
> @@ -1,6 +1,35 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p "$out/${python.sitePackages}"
> +    cp -r ${gz-math}/lib/python/. "$out/${python.sitePackages}/"
> +    runHook postInstall
> +  '';
> +
> +  dependencies = [ ];

```suggestion
```
