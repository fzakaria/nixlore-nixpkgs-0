From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.gitlab.runner: add gitlab runner tests & docs (without IFD)
Date: Sat, 20 Dec 2025 17:35:42 +0000
Message-ID: <472761.rc2637238376@nixpkgs.nixlore.dev>
In-Reply-To: <472761.patch.1cbd52c09b24@nixpkgs.nixlore.dev>
References: <472761@nixpkgs.nixlore.dev> <472761.patch.1cbd52c09b24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472761#discussion_r2637238376
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitlab/runner/podman-runner/scripts/prebuild.nix b/nixos/tests/gitlab/runner/podman-runner/scripts/prebuild.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +    function main() {
> +        print_info
> +        setup
> +        setup_pipeline_scratch_dir
> +    }
> +
> +    section_start gitlab-runner-prebuild "Gitlab-Runner PreBuild Script"

Inconsistent terminology. The documentation uses both 'Gitlab' and 'GitLab' (with different capitalization). The correct official brand name is 'GitLab' (with capital L). The variable name 'gitlab-runner-prebuild-script' on line 49 uses lowercase, but should match the official capitalization in comments for clarity, even though the executable name itself uses lowercase.
```suggestion
    section_start gitlab-runner-prebuild "GitLab-Runner PreBuild Script"
```
