From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Thu, 08 Jan 2026 15:51:59 +0000
Message-ID: <478109.rc2672906227@nixpkgs.nixlore.dev>
In-Reply-To: <478109.patch.6d466ecb8ede@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.patch.6d466ecb8ede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2672906227
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -114,15 +117,30 @@ def retry(fn: Callable, timeout_seconds: int = 900) -> None:
> [...]
> +        self._cmd = script
> +
> +    @property
> +    def machine_name(self) -> str:
> +        """A start script from nixos/modules/virtualiation/qemu-vm.nix.
> +        These Nix commands have the particular characteristic that the
> +        machine name can be extracted out of them via a regex match.
> +        (Admittedly a _very_ implicit contract, evtl. TODO fix)

The comment contains a typo: "evtl." is likely meant to be "eventually" (evt.) or should be expanded for clarity.
```suggestion
        (Admittedly a _very_ implicit contract, TODO: eventually fix this)
```
