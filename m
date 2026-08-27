From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yamtrack: init at 0.26.3; nixos/yamtrack: init module; package dependencies
Date: Thu, 27 Aug 2026 13:26:22 +0000
Message-ID: <501051.rc3872134349@nixpkgs.nixlore.dev>
In-Reply-To: <501051.rc3384822829@nixpkgs.nixlore.dev>
References: <501051@nixpkgs.nixlore.dev> <501051.rc3384822829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501051#discussion_r3872134349
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-decorator-include/default.nix b/pkgs/development/python-modules/django-decorator-include/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  dependencies = [
> +    django
> +    django-appconf
> +  ];
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    ./runtests.sh

The problem is that we now cannot disable any failing tests... but oh well.
