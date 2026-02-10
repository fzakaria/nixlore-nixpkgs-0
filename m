From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clash-verge-rev: 2.4.3 -> 2.4.6; nixos/clash-verge: add group option
Date: Tue, 10 Feb 2026 17:28:07 +0000
Message-ID: <486142.rc2789299779@nixpkgs.nixlore.dev>
In-Reply-To: <486142.patch.881628fa4fad@nixpkgs.nixlore.dev>
References: <486142@nixpkgs.nixlore.dev> <486142.patch.881628fa4fad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486142#discussion_r2789299779
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge-rev/service.nix b/pkgs/by-name/cl/clash-verge-rev/service.nix
> @@ -7,25 +7,25 @@
> [...]
> -  version = "2.0.21";
> +  version = "2.1.1";
>  
>    src = fetchFromGitHub {
>      owner = "clash-verge-rev";
>      repo = "clash-verge-service-ipc";
> +    # upstream uses branch
>      rev = "v${finalAttrs.version}";

Then we should fetch a commit as otherwise the hash breaks if a new commit is pushed onto the branch
