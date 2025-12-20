From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.gitlab.runner: add gitlab runner tests & docs (without IFD)
Date: Sat, 20 Dec 2025 17:35:43 +0000
Message-ID: <472761.rc2637238377@nixpkgs.nixlore.dev>
In-Reply-To: <472761.patch.8fa348c4ba66@nixpkgs.nixlore.dev>
References: <472761@nixpkgs.nixlore.dev> <472761.patch.8fa348c4ba66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472761#discussion_r2637238377
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.md b/nixos/modules/services/misc/gitlab.md
> @@ -116,6 +119,116 @@ will have to run the command as the user that you configured to run
> [...]
> +different executors.
> +
> +The [below example](#ex-gitlab-runner-podman) gives a **more elaborate** example how to
> +configure a Gitlab Runner with caching and reasonably good security practices.
> +
> +::: {#ex-gitlab-runner-podman .example}
> +
> +## Example: Gitlab Runner with `podman` and Nix Store Caching

Inconsistent capitalization in section title. The section title uses 'Gitlab Runner' but the official brand name is 'GitLab Runner' (with capital L). This should be consistent with the official GitLab branding.
