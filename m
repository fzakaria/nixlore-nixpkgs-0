From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ha-mcp: 6.7.1 -> 7.3.0
Date: Wed, 29 Apr 2026 17:09:46 +0000
Message-ID: <511658.rc3162827673@nixpkgs.nixlore.dev>
In-Reply-To: <511658.rc3159230516@nixpkgs.nixlore.dev>
References: <511658@nixpkgs.nixlore.dev> <511658.rc3159230516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511658#discussion_r3162827673
X-GitHub-Login: JamieMagee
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

Not all of them, but quite a few of them. This ended up being easier.
