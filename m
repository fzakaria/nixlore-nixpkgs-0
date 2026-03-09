From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.amd-quark: init at 0.11.1
Date: Mon, 09 Mar 2026 00:41:23 +0000
Message-ID: <498069.rc2902694044@nixpkgs.nixlore.dev>
In-Reply-To: <498069.rc2902635943@nixpkgs.nixlore.dev>
References: <498069@nixpkgs.nixlore.dev> <498069.rc2902635943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498069#discussion_r2902694044
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/amd-quark/default.nix b/pkgs/development/python-modules/amd-quark/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +  };
> +
> +  build-system = [
> +    setuptools
> +    mypy-protobuf
> +  ];
> +
> +  nativeBuildInputs = [ protobuf ];

> Oh, TIL: propagatedNativeBuildInputs
> 
> Python protobuf package carries pkgs.protobuf with itself, that's why it works. protobuf also exists as a transitive dependency now, so that's why it works too
> 
> It did fail for me before, but I guess I fixed the dependencies since then

True, forgot about this one.
