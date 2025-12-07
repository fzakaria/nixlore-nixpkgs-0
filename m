From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.mypyllant: init at 0.9.9
Date: Sun, 07 Dec 2025 00:49:40 +0000
Message-ID: <467747.rc2595748755@nixpkgs.nixlore.dev>
In-Reply-To: <467747.patch.c3d3b88b073c@nixpkgs.nixlore.dev>
References: <467747@nixpkgs.nixlore.dev> <467747.patch.c3d3b88b073c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467747#discussion_r2595748755
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix b/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    polyfactory
> +    pytest-cov
> +    pytest-homeassistant-custom-component
> +    pytest-xdist
> +    pytestCheckHook
> +  ];
> +
> +  dependencies = [

move up
