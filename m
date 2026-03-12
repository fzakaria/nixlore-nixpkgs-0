From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-rabbitmq: init at 2.19.2
Date: Thu, 12 Mar 2026 15:51:21 +0000
Message-ID: <476900.rc2925644540@nixpkgs.nixlore.dev>
In-Reply-To: <476900.rc2709064550@nixpkgs.nixlore.dev>
References: <476900@nixpkgs.nixlore.dev> <476900.rc2709064550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476900#discussion_r2925644540
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-rabbitmq/package.nix b/pkgs/by-name/ku/kubectl-rabbitmq/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  name = "kubectl-rabbitmq";
> +  runtimeInputs = [
> +    coreutils
> +    kubectl-rabbitmq
> +  ];
> +  text = ''
> +    kubectl-rabbitmq "$@"
> +  '';

sorry, just got back to it. In the meantime, kubectl-rabbitmq stopped being a bash script and it's now in Go, so it's no longer relevant
