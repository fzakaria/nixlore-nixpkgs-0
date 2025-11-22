From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mathics3: init at 10.0.1, python3Packages.mathics3-scanner: init at 10.0.1, python3Packages.timed-threads: init at 2.0.0
Date: Sat, 22 Nov 2025 09:28:17 +0000
Message-ID: <460470.rc2552737533@nixpkgs.nixlore.dev>
In-Reply-To: <460470.patch.4a2e3e39b0a4@nixpkgs.nixlore.dev>
References: <460470@nixpkgs.nixlore.dev> <460470.patch.4a2e3e39b0a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460470#discussion_r2552737533
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mathics3/package.nix b/pkgs/by-name/ma/mathics3/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +  optional-dependencies = with python3Packages; {
> +    cython = [ cython ];
> +
> +    dev = [
> +      pexpect
> +      pytest
> +    ];

I doubt if this is needed. It probably means you should run tests with pytest.
