From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh-tpm-agent: init
Date: Wed, 07 Oct 2026 09:05:19 +0000
Message-ID: <479909.rc4205048715@nixpkgs.nixlore.dev>
In-Reply-To: <479909.rc4204251838@nixpkgs.nixlore.dev>
References: <479909@nixpkgs.nixlore.dev> <479909.rc4204251838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479909#discussion_r4205048715
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ssh-tpm-agent.nix b/nixos/tests/ssh-tpm-agent.nix
> @@ -0,0 +1,38 @@
> [...]
> +        virtualisation = {
> +          # Provide a TPM to test vTPM
> +          tpm.enable = true;
> +        };
> +        services.ssh-tpm-agent.enable = true;
> +      };
> +
> +    testScript = ''

Yes I agree I've been stuck on this and I haven't found time to make progress on it, but I will look into pushing a WIP for the testing, but this will be prior to hardening the service
