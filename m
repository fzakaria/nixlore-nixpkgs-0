From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/forgejo.runner: initialize module
Date: Mon, 25 May 2026 13:09:36 +0000
Message-ID: <496325.rc3298323789@nixpkgs.nixlore.dev>
In-Reply-To: <496325.rc3295682894@nixpkgs.nixlore.dev>
References: <496325@nixpkgs.nixlore.dev> <496325.rc3295682894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496325#discussion_r3298323789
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

As we discussed prior to me putting more time into this, I do not plan on using server.connections. So if we want to remove registration token capability, this PR will not meet my needs, and thus I will have to decline to work on it further.
