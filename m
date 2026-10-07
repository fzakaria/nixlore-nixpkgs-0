From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh-tpm-agent: init
Date: Wed, 07 Oct 2026 07:33:57 +0000
Message-ID: <479909.rc4204251475@nixpkgs.nixlore.dev>
In-Reply-To: <479909.patch.09b7e96bfe18@nixpkgs.nixlore.dev>
References: <479909@nixpkgs.nixlore.dev> <479909.patch.09b7e96bfe18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479909#discussion_r4204251475
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/ssh-tpm-agent.nix b/nixos/modules/services/security/ssh-tpm-agent.nix
> @@ -0,0 +1,164 @@
> [...]
> +            };
> +
> +            wantedBy = [ "sockets.target" ];
> +          };
> +        };
> +      };
> +
> +      services.openssh.extraConfig = ''

`services.openssh.settings` should be preferred over `extraConfig`.
