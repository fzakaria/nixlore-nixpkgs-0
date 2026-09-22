From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Tue, 22 Sep 2026 11:05:22 +0000
Message-ID: <505237.rc4070916847@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.a89116e60d9f@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.a89116e60d9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4070916847
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-gui/package.nix b/pkgs/by-name/gz/gz-gui/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +    updateScript = nix-update-script {
> +      extraArgs = [ "--version-regex=${versionPrefix}_([\\d\\.]+)" ];
> +    };
> +  };
> +
> +  meta = {
> +    description = "QML-based application framework for Gazebo robot simulation tools";
> +    homepage = "https://github.com/gazebosim/gz-gui";

```suggestion
   downloadPage = "https://github.com/gazebosim/gz-gui";
   homepage = "https://gazebosim.org/home";
```
