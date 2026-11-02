From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Test driver doctests
Date: Mon, 02 Nov 2026 08:28:14 +0000
Message-ID: <581841.rc4440231985@nixpkgs.nixlore.dev>
In-Reply-To: <581841.rc4437311385@nixpkgs.nixlore.dev>
References: <581841@nixpkgs.nixlore.dev> <581841.rc4437311385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581841#discussion_r4440231985
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -1751,7 +1796,7 @@ def __init__(
>          # See analogous TODO in `QemuStartCommand::machine_name`.
>          super().__init__(
>              out_dir=out_dir,
> -            name=name or self.machine_name_from_start_command(start_command),
> +            name=name or self._machine_name_from_start_command(start_command),

fixed.
