From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mathics3: init at 10.0.1, python3Packages.mathics3-scanner: init at 10.0.1, python3Packages.timed-threads: init at 2.0.0
Date: Sat, 22 Nov 2025 09:27:00 +0000
Message-ID: <460470.rc2552733618@nixpkgs.nixlore.dev>
In-Reply-To: <460470@nixpkgs.nixlore.dev>
References: <460470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460470#discussion_r2552733618
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mathics-scanner/default.nix b/pkgs/development/python-modules/mathics-scanner/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    pyyaml
> +  ];
> +
> +  optional-dependencies = {
> +    dev = [ pytest ];
> +    full = [ ujson ];
> +  };
> +

Please try to run tests https://github.com/Mathics3/mathics-scanner
