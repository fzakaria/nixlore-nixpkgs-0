From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.gitlab.runner: add gitlab runner tests & docs (without IFD)
Date: Sat, 20 Dec 2025 17:35:41 +0000
Message-ID: <472761.rc2637238368@nixpkgs.nixlore.dev>
In-Reply-To: <472761.patch.8fa348c4ba66@nixpkgs.nixlore.dev>
References: <472761@nixpkgs.nixlore.dev> <472761.patch.8fa348c4ba66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472761#discussion_r2637238368
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.md b/nixos/modules/services/misc/gitlab.md
> @@ -116,6 +119,116 @@ will have to run the command as the user that you configured to run
> [...]
> +The [below example](#ex-gitlab-runner-podman) gives a **more elaborate** example how to
> +configure a Gitlab Runner with caching and reasonably good security practices.
> +
> +::: {#ex-gitlab-runner-podman .example}
> +
> +## Example: Gitlab Runner with `podman` and Nix Store Caching
> +
> +The [VM tested `podman-runner`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/continuous-integration/gitlab-runner/runner.nix)

Broken link reference in documentation. The documentation references a module at 'https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/continuous-integration/gitlab-runner/runner.nix', but this path appears to be for the test configuration, not a reusable module. The actual test file is at 'nixos/tests/gitlab/runner/podman-runner/default.nix'. This link should be corrected to point to the correct location.
```suggestion
The [VM tested `podman-runner`](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/gitlab/runner/podman-runner/default.nix)
```
