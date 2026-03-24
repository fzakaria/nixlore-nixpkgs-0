From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-structlog: init at 10.0.0
Date: Tue, 24 Mar 2026 04:59:41 +0000
Message-ID: <502515.rc2978994666@nixpkgs.nixlore.dev>
In-Reply-To: <502515.rc2976575623@nixpkgs.nixlore.dev>
References: <502515@nixpkgs.nixlore.dev> <502515.rc2976575623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502515#discussion_r2978994666
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-structlog/default.nix b/pkgs/development/python-modules/django-structlog/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +    kill $REDIS_PID
> +  '';
> +
> +  pytestFlags = [
> +    "-x"
> +    "--cov=./django_structlog_demo_project"
> +    "--cov-append django_structlog_demo_project"
> +  ];

No need for `-x`. Should `django_structlog_demo_project` be in `enabledTestPaths`?
