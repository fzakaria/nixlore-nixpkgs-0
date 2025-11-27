From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] docs: gitlab-runner with example & VM test (shell-runner & podman-runner)
Date: Thu, 27 Nov 2025 11:43:29 +0000
Message-ID: <441161.rc2568257080@nixpkgs.nixlore.dev>
In-Reply-To: <441161.patch.8e0917aba5dc@nixpkgs.nixlore.dev>
References: <441161@nixpkgs.nixlore.dev> <441161.patch.8e0917aba5dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441161#discussion_r2568257080
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitlab/runner/podman-runner/default.nix b/nixos/tests/gitlab/runner/podman-runner/default.nix
> @@ -0,0 +1,394 @@
> [...]
> +#
> +# Debugging on the VM:
> +# - You can use `journalclt -u gitlab-runner.service`.
> +# - Also inside `~/custodian` (clone this repo there)
> +#   you can run `cd tools/nix/vm && just vm::status`
> +#   to get some information about the
> +#   running stuff.
> +# - You can clean all logs with `journalclt --vacuume-time=1s`

Corrected spelling of 'journalclt' to 'journalctl'.
```suggestion
# - You can use `journalctl -u gitlab-runner.service`.
# - Also inside `~/custodian` (clone this repo there)
#   you can run `cd tools/nix/vm && just vm::status`
#   to get some information about the
#   running stuff.
# - You can clean all logs with `journalctl --vacuume-time=1s`
```
