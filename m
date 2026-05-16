From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: improve and refactor for better understanding
Date: Sat, 16 May 2026 12:06:15 +0000
Message-ID: <520875.rc3252774738@nixpkgs.nixlore.dev>
In-Reply-To: <520875.r4303618782@nixpkgs.nixlore.dev>
References: <520875@nixpkgs.nixlore.dev> <520875.r4303618782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520875#discussion_r3252774738
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitlab/runner/podman-runner/scripts/copy-to-nix-store.nix b/nixos/tests/gitlab/runner/podman-runner/scripts/copy-to-nix-store.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +      if ! podman volume inspect "${podman-volume}"; then
> +        echo "No '${podman-volume}' volume found -> Skip copy derivation to it"
> +        exit 0
> +      fi
> +
> +      if ! podman image inspect "${image}"; then
> +        echo "Image not know, load it."

Typo in user-facing message: "Image not know" should be "Image not known".
