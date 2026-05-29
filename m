From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/forgejo.runner: initialize module
Date: Fri, 29 May 2026 14:55:37 +0000
Message-ID: <496325.rc3325140135@nixpkgs.nixlore.dev>
In-Reply-To: <496325.rc3295682894@nixpkgs.nixlore.dev>
References: <496325@nixpkgs.nixlore.dev> <496325.rc3295682894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496325#discussion_r3325140135
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/forgejo-runner.nix b/nixos/modules/services/continuous-integration/forgejo-runner.nix
> @@ -0,0 +1,417 @@
> [...]
> +                          --config ${configFile}
> +
> +                        printf '%s' "$LABELS_WANTED_HASH" > "$LABELS_FILE"
> +                      fi
> +                    '';
> +                  }
> +                ))
> +              ];

If registration token is a blocker for you, let me know and I'll close this PR and let someone else pick it up.
