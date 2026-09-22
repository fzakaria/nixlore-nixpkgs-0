From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Tue, 22 Sep 2026 11:06:46 +0000
Message-ID: <505237.rc4070926495@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.1519da394179@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.1519da394179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4070926495
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-msgs/package.nix b/pkgs/by-name/gz/gz-msgs/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +    updateScript = nix-update-script {
> +      extraArgs = [ "--version-regex=${versionPrefix}_([\\d\\.]+)" ];
> +    };
> +  };
> +
> +  meta = {
> +    description = "Protobuf messages for the Gazebo robot simulation libraries";
> +    homepage = "https://github.com/gazebosim/gz-msgs";

```suggestion
    downloadPage = "https://github.com/gazebosim/gz-msgs";
    homepage = "https://gazebosim.org/home";
```
