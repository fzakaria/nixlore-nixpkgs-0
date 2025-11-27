From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] docs: gitlab-runner with example & VM test (shell-runner & podman-runner)
Date: Thu, 27 Nov 2025 11:43:30 +0000
Message-ID: <441161.rc2568257166@nixpkgs.nixlore.dev>
In-Reply-To: <441161.patch.762916259a6c@nixpkgs.nixlore.dev>
References: <441161@nixpkgs.nixlore.dev> <441161.patch.762916259a6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441161#discussion_r2568257166
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.md b/nixos/modules/services/misc/gitlab.md
> @@ -116,6 +119,89 @@ will have to run the command as the user that you configured to run
> [...]
> +    (variable `alpineImage`).
> +  - `local/ubuntu`: An image based on Ubuntu with a Nix installation
> +    (variable `ubuntuImage`).
> +  - `local/nix`: An image based on Nix which only comes with `nix`
> +    installed(variable `nixImage`).
> +
> +  **Images for VM Setup**:
> +  - `local/nix-daemon-image`: An image with with a Nix daemon which is

Duplicate word 'with' should be removed.
```suggestion
  - `local/nix-daemon-image`: An image with a Nix daemon which is
```
