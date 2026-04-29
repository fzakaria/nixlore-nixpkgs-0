From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ha-mcp: 6.7.1 -> 7.3.0
Date: Wed, 29 Apr 2026 07:22:22 +0000
Message-ID: <511658.rc3159230516@nixpkgs.nixlore.dev>
In-Reply-To: <511658.patch.4782412c3125@nixpkgs.nixlore.dev>
References: <511658@nixpkgs.nixlore.dev> <511658.patch.4782412c3125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511658#discussion_r3159230516
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/ha-mcp/package.nix b/pkgs/by-name/ha/ha-mcp/package.nix
> @@ -7,27 +7,28 @@
> [...]
> +    hash = "sha256-boWqv8lSN/UiqSRhVBgbucX+RC6q14Oa4WzkJPeZzVw=";
>    };
>  
>    build-system = with python3Packages; [
>      setuptools
>    ];
>  
> +  pythonRelaxDeps = true;

Do we really need to relax all of them?
