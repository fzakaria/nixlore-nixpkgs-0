From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] docs: gitlab-runner with example & VM test (shell-runner & podman-runner)
Date: Thu, 27 Nov 2025 11:43:28 +0000
Message-ID: <441161.rc2568257050@nixpkgs.nixlore.dev>
In-Reply-To: <441161.patch.762916259a6c@nixpkgs.nixlore.dev>
References: <441161@nixpkgs.nixlore.dev> <441161.patch.762916259a6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441161#discussion_r2568257050
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitlab/runner/podman-runner/scripts/prebuild.nix b/nixos/tests/gitlab/runner/podman-runner/scripts/prebuild.nix
> @@ -0,0 +1,84 @@
> [...]
> +        touch ~/.config/nix/nix.conf
> +        echo "experimental-features = nix-command flakes" >>~/.config/nix/nix.conf
> +    }
> +
> +    function setup_pipeline_scratch_dir() {
> +        scratch_dir="/scratch/$CI_PIPELINE_ID"
> +
> +        echo "Create scrtach directory for pipeline: $scratch_dir"

Corrected spelling of 'scrtach' to 'scratch'.
```suggestion
        echo "Create scratch directory for pipeline: $scratch_dir"
```
