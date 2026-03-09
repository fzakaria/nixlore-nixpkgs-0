From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.amd-quark: init at 0.11.1
Date: Mon, 09 Mar 2026 00:27:35 +0000
Message-ID: <498069.rc2902673332@nixpkgs.nixlore.dev>
In-Reply-To: <498069.rc2902635943@nixpkgs.nixlore.dev>
References: <498069@nixpkgs.nixlore.dev> <498069.rc2902635943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498069#discussion_r2902673332
X-GitHub-Login: CertainLach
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

Ok, it needs both python and non-python version after all, I was mistaken because in case of python - this dependency exists as a transitive, that's why it did work
