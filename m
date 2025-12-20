From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.gitlab.runner: add gitlab runner tests & docs (without IFD)
Date: Sat, 20 Dec 2025 17:35:41 +0000
Message-ID: <472761.rc2637238363@nixpkgs.nixlore.dev>
In-Reply-To: <472761.patch.1cbd52c09b24@nixpkgs.nixlore.dev>
References: <472761@nixpkgs.nixlore.dev> <472761.patch.1cbd52c09b24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472761#discussion_r2637238363
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitlab/runner/podman-runner/scripts/prebuild.nix b/nixos/tests/gitlab/runner/podman-runner/scripts/prebuild.nix
> @@ -0,0 +1,55 @@
> [...]
> +        # shellcheck disable=SC1091
> +        . "${nix}/etc/profile.d/nix-daemon.sh"
> +    }
> +
> +    function setup_pipeline_scratch_dir() {
> +        scratch_dir="/scratch/$CI_PIPELINE_ID"
> +
> +        echo "Create scrtach directory for pipeline: $scratch_dir"

Spelling error: 'scrtach' should be 'scratch'.
```suggestion
        echo "Create scratch directory for pipeline: $scratch_dir"
```
