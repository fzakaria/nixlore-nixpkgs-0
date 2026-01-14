From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: document systemd-nspawn test containers
Date: Wed, 14 Jan 2026 08:25:56 +0000
Message-ID: <479968.rc2689451811@nixpkgs.nixlore.dev>
In-Reply-To: <479968.r3659469833@nixpkgs.nixlore.dev>
References: <479968@nixpkgs.nixlore.dev> <479968.r3659469833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479968#discussion_r2689451811
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py b/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py
> @@ -0,0 +1,275 @@
> [...]
> +                logger.warning(
> +                    f"TAP {tap_name} not found; container will be isolated from VDE"
> +                )
> +
> +        yield bridge_name
> +    finally:
> +        # To avoid racing against other nspawn containers that also
> +        # releasing this vlan, grab an exclusive lock.

Grammatical error: "releasing" should be "are releasing" or the comment should be restructured to read "that are also releasing this vlan" or "that also need to release this vlan".
```suggestion
        # that are also releasing this vlan, grab an exclusive lock.
```
