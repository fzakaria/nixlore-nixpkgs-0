From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] docs: gitlab-runner with example & VM test (shell-runner & podman-runner)
Date: Thu, 27 Nov 2025 11:43:30 +0000
Message-ID: <441161.rc2568257206@nixpkgs.nixlore.dev>
In-Reply-To: <441161.patch.6e36fe8d5e70@nixpkgs.nixlore.dev>
References: <441161@nixpkgs.nixlore.dev> <441161.patch.6e36fe8d5e70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441161#discussion_r2568257206
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitlab-runner/runner.md b/nixos/modules/services/continuous-integration/gitlab-runner/runner.md
> @@ -0,0 +1,77 @@
> [...]
> +
> +    Container configuration files (`auxRootFiles`) are copied to all containers to
> +    ensure `podman` works inside the job containers.
> +
> +  - The job containers do **not** mount the `podman` socket from the host (NixOS
> +    VM) mounted for security reasons.
> +
> +    **Note:**: Building container images with `buildah` (stripped

Extra colon after 'Note' should be removed.
```suggestion
    **Note:** Building container images with `buildah` (stripped
```
