From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlit-tui: init at 1.0.1
Date: Thu, 18 Dec 2025 23:40:17 +0000
Message-ID: <472154.rc2633031076@nixpkgs.nixlore.dev>
In-Reply-To: <472154.rc2632954334@nixpkgs.nixlore.dev>
References: <472154@nixpkgs.nixlore.dev> <472154.rc2632954334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472154#discussion_r2633031076
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlit-tui/package.nix b/pkgs/by-name/sq/sqlit-tui/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  pythonRelaxDeps = [
> +    "paramiko"
> +  ];
> +
> +  nativeCheckInputs = with python3Packages; [
> +    pytestCheckHook
> +    pytest-asyncio
> +    uv

it isn't !
