From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: document systemd-nspawn test containers
Date: Wed, 14 Jan 2026 08:25:56 +0000
Message-ID: <479968.rc2689451827@nixpkgs.nixlore.dev>
In-Reply-To: <479968.r3659469833@nixpkgs.nixlore.dev>
References: <479968@nixpkgs.nixlore.dev> <479968.r3659469833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479968#discussion_r2689451827
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-script-prepend.py b/nixos/lib/test-script-prepend.py
> @@ -34,16 +35,27 @@ def __call__(
> [...]
> +    ) -> BaseMachine:
> +        if "keep_vm_state" in kwargs:
> +            warnings.warn(
> +                "The 'keep_vm_state' argument is deprecated. Use 'keep_machine_state' instead.",
> +                DeprecationWarning,
> +                stacklevel=2
> +            )
> +            keep_machine_state = kwargs.pop("keep_vm_state")

Variable keep_machine_state is not used.
```suggestion
            kwargs.pop("keep_vm_state")
```
