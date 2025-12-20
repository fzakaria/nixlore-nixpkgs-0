From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.gitlab.runner: add gitlab runner tests & docs (without IFD)
Date: Sat, 20 Dec 2025 17:35:40 +0000
Message-ID: <472761.rc2637238361@nixpkgs.nixlore.dev>
In-Reply-To: <472761.patch.8fa348c4ba66@nixpkgs.nixlore.dev>
References: <472761@nixpkgs.nixlore.dev> <472761.patch.8fa348c4ba66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472761#discussion_r2637238361
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.md b/nixos/modules/services/misc/gitlab.md
> @@ -116,6 +119,116 @@ will have to run the command as the user that you configured to run
> [...]
> +  - **Cleanup Disk Space**:
> +
> +    With this setup its really easy to clean the `nix-daemon-container`
> +    (e.g. if you run out of disk space), then reboot and have the runner in a clean state.
> +    You can do the following to effectively clean everything and start with fresh volumes safely:
> +
> +    ```bash
> +    # Stop the Gitlab runner.

Inconsistent capitalization. Uses 'Gitlab' but should use 'GitLab' to match the official GitLab branding (with capital L).
```suggestion
    # Stop the GitLab runner.
```
