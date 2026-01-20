From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-rabbitmq: init at 2.19.2
Date: Tue, 20 Jan 2026 16:13:15 +0000
Message-ID: <476900.rc2709064550@nixpkgs.nixlore.dev>
In-Reply-To: <476900.patch.6ea37ef49f8e@nixpkgs.nixlore.dev>
References: <476900@nixpkgs.nixlore.dev> <476900.patch.6ea37ef49f8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476900#discussion_r2709064550
X-GitHub-Login: SuperSandro2000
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

Why do we not just wrap with wrapProgram kubectl-rabbitmq to add coreutils?
