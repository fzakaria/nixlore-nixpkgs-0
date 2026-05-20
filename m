From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch-cluster: init at 2.6.3-unstable-2026-03-26
Date: Wed, 20 May 2026 11:38:54 +0000
Message-ID: <522208.rc3273588207@nixpkgs.nixlore.dev>
In-Reply-To: <522208.patch.42105ea921dc@nixpkgs.nixlore.dev>
References: <522208@nixpkgs.nixlore.dev> <522208.patch.42105ea921dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522208#discussion_r3273588207
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch-cluster/default.nix b/pkgs/development/python-modules/torch-cluster/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  pythonImportsCheck = [ "torch_cluster" ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  preCheck = ''
> +    rm -rf torch_cluster

add comment
