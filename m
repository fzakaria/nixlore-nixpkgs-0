From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.mcp: 2.2.0 -> 2.3.0
Date: Sun, 25 Oct 2026 15:08:43 +0000
Message-ID: <578499.rc4371288974@nixpkgs.nixlore.dev>
In-Reply-To: <578499.patch.6b072b38d627@nixpkgs.nixlore.dev>
References: <578499@nixpkgs.nixlore.dev> <578499.patch.6b072b38d627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578499#discussion_r4371288974
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcp-server-time/package.nix b/pkgs/by-name/mc/mcp-server-time/package.nix
> @@ -32,6 +32,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
>      freezegun
>      pytestCheckHook
> +    pytest-asyncio
> +  ];
> +
> +  disabledTests = [
> +    "test_console_script_boots_over_stdio"
> +    "test_console_script_rejects_an_invalid_local_timezone"

same here
