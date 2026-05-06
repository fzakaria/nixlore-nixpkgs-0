From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xacro: init at 2.1.1, xacrodoc: init at 2.0.1
Date: Wed, 06 May 2026 14:52:35 +0000
Message-ID: <517018.rc3196398826@nixpkgs.nixlore.dev>
In-Reply-To: <517018.patch.bc00f47c44f4@nixpkgs.nixlore.dev>
References: <517018@nixpkgs.nixlore.dev> <517018.patch.bc00f47c44f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517018#discussion_r3196398826
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xacro/package.nix b/pkgs/by-name/xa/xacro/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  dependencies = [
> +    pyyaml
> +  ];
> +
> +  pythonImportsCheck = [
> +    "xacro"
> +  ];
> +

any way to get these tests running? https://github.com/ros/xacro/tree/ros2/test
