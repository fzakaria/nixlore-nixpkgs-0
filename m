From: "Nebucatnetzer" <Nebucatnetzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] docs: gitlab-runner with example & VM test (shell-runner & podman-runner)
Date: Sun, 16 Nov 2025 11:26:14 +0000
Message-ID: <441161.rc2531836583@nixpkgs.nixlore.dev>
In-Reply-To: <441161.patch.6e36fe8d5e70@nixpkgs.nixlore.dev>
References: <441161@nixpkgs.nixlore.dev> <441161.patch.6e36fe8d5e70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441161#discussion_r2531836583
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitlab-runner/runner.md b/nixos/modules/services/continuous-integration/gitlab-runner/runner.md
> @@ -0,0 +1,72 @@
> [...]
> +- The executor is `podman` which gives you better additional safety than
> +  `docker`. That means every job is run in a `podman` container.
> +
> +- The following container **images** are built with Nix:
> +
> +  **For Gitlab Jobs**:
> +
> +  - an image based on Ubuntu (name: `local/alpine`) with a Nix installation used

There is a mixup with the names here.
You call the Ubuntu image `local/alpine` and vise versa.
