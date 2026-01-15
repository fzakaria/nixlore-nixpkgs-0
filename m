From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] frigate: migrate from tensorflow to ai-edge-litert
Date: Thu, 15 Jan 2026 02:23:56 +0000
Message-ID: <480163.rc2692734745@nixpkgs.nixlore.dev>
In-Reply-To: <480163.patch.1235bf64d59e@nixpkgs.nixlore.dev>
References: <480163@nixpkgs.nixlore.dev> <480163.patch.1235bf64d59e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480163#discussion_r2692734745
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ai-edge-litert/update.py b/pkgs/development/python-modules/ai-edge-litert/update.py
> @@ -0,0 +1,87 @@
> [...]
> +
> +
> +def get_platform(platform: str) -> str:
> +    platform_map = {
> +        "manylinux_2_27_x86_64": "x86_64-linux",
> +        "manylinux_2_27_aarch64": "aarch64-linux",
> +        "macosx_12_0_arm64": "aarch64-darwin",
> +    }

Could be made more robust by ignoring the version.
