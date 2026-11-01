From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Test driver doctests
Date: Sun, 01 Nov 2026 21:02:18 +0000
Message-ID: <581841.rc4437327181@nixpkgs.nixlore.dev>
In-Reply-To: <581841.patch.ad8d8b2dd6bd@nixpkgs.nixlore.dev>
References: <581841@nixpkgs.nixlore.dev> <581841.patch.ad8d8b2dd6bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581841#discussion_r4437327181
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -496,17 +538,10 @@ def get_unit_info(self, unit: str, user: str | None = None) -> dict[str, str]:
> [...]
> -        def tuple_from_line(line: str) -> tuple[str, str]:
> -            match = line_pattern.match(line)
> -            assert match is not None
> -            return match[1], match[2]
> -
>          return dict(
> -            tuple_from_line(line)
> +            parsed

This is no longer having the `assert` that `tuple_from_line` had.
