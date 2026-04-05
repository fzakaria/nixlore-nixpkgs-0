From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-rabbitmq: init at 2.19.2
Date: Sun, 05 Apr 2026 16:34:43 +0000
Message-ID: <476900.rc3037069934@nixpkgs.nixlore.dev>
In-Reply-To: <476900.patch.6ea37ef49f8e@nixpkgs.nixlore.dev>
References: <476900@nixpkgs.nixlore.dev> <476900.patch.6ea37ef49f8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476900#discussion_r3037069934
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-rabbitmq/package.nix b/pkgs/by-name/ku/kubectl-rabbitmq/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  vendorHash = "sha256-Ccxu5NcP2W5Ur6FxPnOft9XibdarYinWaxMtXyqNydk=";
> +
> +  postPatch = ''
> +    substituteInPlace bin/kubectl-rabbitmq-plugin/go.mod go.mod \
> +      --replace-fail 'go 1.25.8' 'go 1.25.7'
> +  '';
> +

go 1.26 is now the default. please rebase on master and drop this
