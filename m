From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/{act,gitea-actions}-runner: refactor, nixos/forgejo-runner: init
Date: Sat, 31 Jan 2026 14:45:58 +0000
Message-ID: <485596.rc2749640042@nixpkgs.nixlore.dev>
In-Reply-To: <485596.patch.16fd1c084d8e@nixpkgs.nixlore.dev>
References: <485596@nixpkgs.nixlore.dev> <485596.patch.16fd1c084d8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485596#discussion_r2749640042
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/act-runner/forgejo-runner.nix b/nixos/modules/services/continuous-integration/act-runner/forgejo-runner.nix
> @@ -0,0 +1,14 @@
> [...]
> +    (import ./generic.nix {
> +      attributeName = "forgejo-runner";
> +      name = "forgejo";
> +      prettyName = "Forgejo";
> +      runnerPrettyName = "Forgejo Runner";
> +      srcUrl = "https://code.forgejo.org/forgejo/runner";
> +      docsUrl = "https://forgejo.org/docs/latest/user/actions/overview";
> +      labelsUrl = "https://forgejo.org/docs/latest/admin/actions";

Nit: preserve the same order of arguments as the gitea runner. This order seems more logical so I think the other should be changed.
