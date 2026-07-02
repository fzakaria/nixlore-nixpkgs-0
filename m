From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helmPlugins.helm-unittest: add smoke passthru test
Date: Thu, 02 Jul 2026 14:47:15 +0000
Message-ID: <534190.rc3513967964@nixpkgs.nixlore.dev>
In-Reply-To: <534190.rc3513909735@nixpkgs.nixlore.dev>
References: <534190@nixpkgs.nixlore.dev> <534190.rc3513909735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534190#discussion_r3513967964
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix
> @@ -1,14 +1,19 @@
> [...]
>    fetchFromGitHub,
> +  kubernetes-helm,
>    lib,
>    nix-update-script,
> +  runCommand,
> +  wrapHelm,
> +  writableTmpDirAsHomeHook,
> +  yq-go,

> In order to run the post-render tests successfully, make sure the tool yq is installed on the path.
