From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Tue, 22 Sep 2026 11:00:18 +0000
Message-ID: <505237.rc4070881670@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.0d31df23a3d4@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.0d31df23a3d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4070881670
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-common/package.nix b/pkgs/by-name/gz/gz-common/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +    updateScript = nix-update-script {
> +      extraArgs = [ "--version-regex=${versionPrefix}_([\\d\\.]+)" ];
> +    };
> +  };
> +
> +  meta = {
> +    description = "Common libraries for the Gazebo projects (audio, graphics, geospatial, AV)";
> +    homepage = "https://github.com/gazebosim/gz-common";

```suggestion
    downloadPage = "https://github.com/gazebosim/gz-common";
    homepage = "https://gazebosim.org/home";
```
