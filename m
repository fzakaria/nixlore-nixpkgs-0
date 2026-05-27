From: "frantathefranta" <frantathefranta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/forgejo.runner: initialize module
Date: Wed, 27 May 2026 13:52:37 +0000
Message-ID: <496325.rc3311229918@nixpkgs.nixlore.dev>
In-Reply-To: <496325.patch.f7767d001de0@nixpkgs.nixlore.dev>
References: <496325@nixpkgs.nixlore.dev> <496325.patch.f7767d001de0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496325#discussion_r3311229918
X-GitHub-Login: frantathefranta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/forgejo-runner.nix b/nixos/modules/services/continuous-integration/forgejo-runner.nix
> @@ -0,0 +1,387 @@
> [...]
> +                      labels = labelsOption;
> +                      token_url = mkOption {
> +                        type = types.pathWith { inStore = false; };
> +                        description = ''
> +                          Path to the Forgejo v15+ pre-registered runner token.
> +                          Supports a single placeholder: `$CREDENTIALS_DIRECTORY`
> +
> +                          Can be combined with `instances.<instance>.credentails`

Typo in `credentials` (says credent**ai**ls)
