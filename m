From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.gitlab.runner: add gitlab runner tests & docs (without IFD)
Date: Sat, 20 Dec 2025 17:35:43 +0000
Message-ID: <472761.rc2637238379@nixpkgs.nixlore.dev>
In-Reply-To: <472761.patch.8fa348c4ba66@nixpkgs.nixlore.dev>
References: <472761@nixpkgs.nixlore.dev> <472761.patch.8fa348c4ba66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472761#discussion_r2637238379
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.md b/nixos/modules/services/misc/gitlab.md
> @@ -116,6 +119,116 @@ will have to run the command as the user that you configured to run
> [...]
> +## Runner {#module-services-gitlab-runner}
> +
> +GitLab Runner is a CI runner which is an executable which you can host yourself.
> +A Gitlab pipeline runs operations over a Gitlab Runner. These can include
> +building an executable, running a test suite, pushing a docker image, etc. The
> +Gitlab Runner receives jobs from Gitlab which it then dispatches to the
> +configured executors
> +([`docker` (`podman`), or `shell` or `kubernetes`](https://docs.gitlab.com/runner/executors)).

Inconsistent capitalization. The section uses 'Gitlab Runner' and 'Gitlab pipeline' but should use 'GitLab Runner' and 'GitLab pipeline' to match the official GitLab branding (with capital L).
