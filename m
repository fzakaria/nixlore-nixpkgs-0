From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radio-active: init at 2.9.1
Date: Tue, 09 Sep 2025 03:37:21 +0000
Message-ID: <441029.rc2331920210@nixpkgs.nixlore.dev>
In-Reply-To: <441029.rc2331836539@nixpkgs.nixlore.dev>
References: <441029@nixpkgs.nixlore.dev> <441029.rc2331836539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441029#discussion_r2331920210
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radio-active/package.nix b/pkgs/by-name/ra/radio-active/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +    pyradios_1-0-2
> +    zenlog
> +    requests-cache
> +    rich
> +    pick
> +  ];
> +
> +  propagatedBuildInputs = [

Is this documented somewhere?  It seems to build, and run, so I'm happy to make the change if this is how things are done now x-)

> ...  Again, much of this is based on pre-exisiting code found in the `pythonPackages` set.
