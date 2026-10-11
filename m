From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Sun, 11 Oct 2026 22:15:02 +0000
Message-ID: <543078.rc4243467201@nixpkgs.nixlore.dev>
In-Reply-To: <543078.rc4234244668@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.rc4234244668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r4243467201
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -624,6 +666,38 @@ def window_is_visible(last_try: bool) -> bool:
> [...]
> +        delay: Duration | None = dt.timedelta(milliseconds=10),
> +        log: bool | None = True,
> +    ) -> None:
> +        """
> +        Simulate pressing a key or key chord, e.g.,
> +        `send_key("ctrl-alt-delete")`.
> +
> +        Portable key names include printable ASCII characters, function keys,

@jfly not sure if we should document their stuff in our codebase? MIght make more sense to fix the upstream docs instead?

Also, the link should probably be https://www.qemu.org/docs/master/interop/qemu-qmp-ref.html#enum-QMP-ui.QKeyCode.
