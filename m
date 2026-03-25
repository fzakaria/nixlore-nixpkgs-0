From: "ElnuDev" <ElnuDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pureref: 2.0.3 -> 2.1.1
Date: Wed, 25 Mar 2026 04:18:56 +0000
Message-ID: <485934.rc2985635950@nixpkgs.nixlore.dev>
In-Reply-To: <485934.patch.e3a9537b76c1@nixpkgs.nixlore.dev>
References: <485934@nixpkgs.nixlore.dev> <485934.patch.e3a9537b76c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485934#discussion_r2985635950
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pureref/package.nix b/pkgs/by-name/pu/pureref/package.nix
> @@ -19,7 +19,7 @@ let
>            cacert
>            dpkg
>          ];
> -        outputHash = "sha256-VdKu1YQa+//FbNWqgTPoUhY4pSekgVohI53D4i5hVkQ=";
> +        outputHash = "sha256-1zZkZNARVfs2Vo4JIpwq7OYSIVga4Iaqs2XJlYYQuGE=";

pureref must have silently changed their binary since February, this is no longer up to date. 

```suggestion
        outputHash = "sha256-Dyozn6WJ93AvXavlW3xmY5p5TsQxU+dJkogEBE8e+zs=";
```
