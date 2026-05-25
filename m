From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/forgejo.runner: initialize module
Date: Mon, 25 May 2026 14:12:06 +0000
Message-ID: <496325.rc3298605486@nixpkgs.nixlore.dev>
In-Reply-To: <496325.rc3295682894@nixpkgs.nixlore.dev>
References: <496325@nixpkgs.nixlore.dev> <496325.rc3295682894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496325#discussion_r3298605486
X-GitHub-Login: mweinelt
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

Can you say why you are stuck on the legacy options? I have a hard time understanding why are you are blocking their removal when settings are equally powerful.
