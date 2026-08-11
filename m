From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skggm: init at 0.2.8-unstable-2025-06-14
Date: Tue, 11 Aug 2026 20:22:07 +0000
Message-ID: <543845.rc3761430507@nixpkgs.nixlore.dev>
In-Reply-To: <543845.rc3753638281@nixpkgs.nixlore.dev>
References: <543845@nixpkgs.nixlore.dev> <543845.rc3753638281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543845#discussion_r3761430507
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skggm/default.nix b/pkgs/development/python-modules/skggm/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +    '';
> +
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  dependencies = [
> +    black

My bad, added by mistake, it was in the requirements file, but of course it isn't necessary
