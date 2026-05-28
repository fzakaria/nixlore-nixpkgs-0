From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghr-cli: init at 0.8.1
Date: Thu, 28 May 2026 16:10:41 +0000
Message-ID: <525169.rc3319148243@nixpkgs.nixlore.dev>
In-Reply-To: <525169.patch.3f2566326544@nixpkgs.nixlore.dev>
References: <525169@nixpkgs.nixlore.dev> <525169.patch.3f2566326544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525169#discussion_r3319148243
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghr-cli/package.nix b/pkgs/by-name/gh/ghr-cli/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Fast terminal workspace for staying on top of GitHub.";
> +    homepage = "https://catcoding.me/ghr/";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ pborzenkov ];
> +    mainProgram = "ghr-cli";

the executable is [`ghr`](https://github.com/chenyukang/ghr/blob/822b4cc1b71156b99961ec253babc5da5e97f3c7/Cargo.toml#L14)
```suggestion
    mainProgram = "ghr";
```
