From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.meshcore: init at 2.1.5
Date: Sat, 06 Sep 2025 15:34:04 +0000
Message-ID: <440687.rc2327720409@nixpkgs.nixlore.dev>
In-Reply-To: <440687.patch.87f19f9c8ca7@nixpkgs.nixlore.dev>
References: <440687@nixpkgs.nixlore.dev> <440687.patch.87f19f9c8ca7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440687#discussion_r2327720409
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/meshcore/default.nix b/pkgs/development/python-modules/meshcore/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Python library for communicating with meshcore companion radios";
> +    homepage = "https://github.com/meshcore-dev/meshcore_py";
> +    license = licenses.mit;
> +    maintainers = [ lib.maintainers.haylin ];
> +  };

Don't do both `with lib` and `lib.` -- pick a lane. :)
