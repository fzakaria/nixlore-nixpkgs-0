From: "sigmonsays" <sigmonsays@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sncli: init at 0.4.4
Date: Mon, 21 Jul 2025 21:48:53 +0000
Message-ID: <427228.rc2220431606@nixpkgs.nixlore.dev>
In-Reply-To: <427228.rc2220429128@nixpkgs.nixlore.dev>
References: <427228@nixpkgs.nixlore.dev> <427228.rc2220429128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427228#discussion_r2220431606
X-GitHub-Login: sigmonsays
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simperium3/default.nix b/pkgs/development/python-modules/simperium3/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  propagatedBuildInputs = with python3Packages; [ requests ];
> +
> +  meta = with lib; {
> +    description = "Simperium client library for Python";
> +    homepage = "https://github.com/Simperium/simperium-python";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ javaes ];

Meant to fix that.
