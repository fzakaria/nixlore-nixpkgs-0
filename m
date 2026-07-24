From: "grandjeanlab" <grandjeanlab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.metbrewer: init at 0-unstable-2025-01-03
Date: Fri, 24 Jul 2026 15:31:04 +0000
Message-ID: <536963.rc3646457600@nixpkgs.nixlore.dev>
In-Reply-To: <536963.rc3543493138@nixpkgs.nixlore.dev>
References: <536963@nixpkgs.nixlore.dev> <536963.rc3543493138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536963#discussion_r3646457600
X-GitHub-Login: grandjeanlab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/metbrewer/default.nix b/pkgs/development/python-modules/metbrewer/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  '';
> +
> +  pythonImportsCheck = [
> +    "met_brewer"
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/BlakeRMills/MetBrew";

done. stupid mistake. thanks for catching this one.
