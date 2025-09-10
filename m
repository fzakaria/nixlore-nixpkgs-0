From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.gruvbox: unstable-2022-04-19 -> 2.0.1
Date: Wed, 10 Sep 2025 16:35:14 +0000
Message-ID: <441723.rc2337302477@nixpkgs.nixlore.dev>
In-Reply-To: <441723.patch.50ba678725f9@nixpkgs.nixlore.dev>
References: <441723@nixpkgs.nixlore.dev> <441723.patch.50ba678725f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441723#discussion_r2337302477
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -370,12 +370,12 @@ in
> [...]
> -    version = "unstable-2022-04-19";
> +    version = "unstable-2025-09-10";
>      src = fetchFromGitHub {
>        owner = "egel";
>        repo = "tmux-gruvbox";
> -      rev = "3f9e38d7243179730b419b5bfafb4e22b0a969ad";
> -      hash = "sha256-jvGCrV94vJroembKZLmvGO8NknV1Hbgz2IuNmc/BE9A=";
> +      rev = "aeb30c7172a8ed8663409207814cf47d9df10d15";

so this turns into 
```suggestion
      tag = "v${version}";
```
