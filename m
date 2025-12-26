From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: 2.4.3 -> 2.4.4
Date: Fri, 26 Dec 2025 16:01:58 +0000
Message-ID: <472644.rc2648404850@nixpkgs.nixlore.dev>
In-Reply-To: <472644.patch.4fe2d38837c9@nixpkgs.nixlore.dev>
References: <472644@nixpkgs.nixlore.dev> <472644.patch.4fe2d38837c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472644#discussion_r2648404850
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge-rev/service.nix b/pkgs/by-name/cl/clash-verge-rev/service.nix
> @@ -7,25 +7,24 @@
> [...]
> +  version = "2.0.26";
>  
>    src = fetchFromGitHub {
>      owner = "clash-verge-rev";
>      repo = "clash-verge-service-ipc";
> -    rev = "v${finalAttrs.version}";
> -    hash = "sha256-9c9fM1l31NbY//Ri50Ql60BWWgISjMWj72ABixRaXvM=";
> +    # Use revision because version tag will be removed when a new version come out.

```suggestion
    # Use revision because version tag will be removed when a new version comes out.
```
