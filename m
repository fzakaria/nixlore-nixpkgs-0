From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.prometrix: 0.1.18-unstable-2024-04-30 -> 0.2.9-unstable-2026-03-01; krr: 1.7.1 -> 1.28.0
Date: Mon, 06 Apr 2026 16:23:17 +0000
Message-ID: <498992.rc3040436713@nixpkgs.nixlore.dev>
In-Reply-To: <498992.patch.57df6b7284a3@nixpkgs.nixlore.dev>
References: <498992@nixpkgs.nixlore.dev> <498992.patch.57df6b7284a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498992#discussion_r3040436713
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krr/package.nix b/pkgs/by-name/kr/krr/package.nix
> @@ -1,52 +1,64 @@
> [...]
>    ];
>  
>    nativeCheckInputs = with python3.pkgs; [
> +    pytest-asyncio
>      pytestCheckHook
>    ];
>  
> +  # https://github.com/robusta-dev/krr/issues/435

Wait a second, we do not care if pillow supports the python version, nixpkgs already took care of that.
