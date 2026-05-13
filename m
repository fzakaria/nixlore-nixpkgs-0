From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrkflw: 0.7.3 -> 0.8.0
Date: Wed, 13 May 2026 13:46:23 +0000
Message-ID: <512536.rc3234752524@nixpkgs.nixlore.dev>
In-Reply-To: <512536.rc3231520831@nixpkgs.nixlore.dev>
References: <512536@nixpkgs.nixlore.dev> <512536.rc3231520831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512536#discussion_r3234752524
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wr/wrkflw/package.nix b/pkgs/by-name/wr/wrkflw/package.nix
> @@ -3,34 +3,52 @@
> [...]
> +    git init -b main
> +    git add .
> +    git -c user.name="John Smith" -c user.email=john.smith@example.com commit -m "initial commit"
> +    export HOME=$(mktemp -d)
> +  '';
> +
>    doInstallCheck = true;
>    nativeInstallCheckInputs = [ versionCheckHook ];

Ok, added the hook.
