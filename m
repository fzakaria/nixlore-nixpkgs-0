From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch-memory-saver: init at 0.0.9.post1
Date: Tue, 02 Jun 2026 13:56:26 +0000
Message-ID: <527095.rc3341723903@nixpkgs.nixlore.dev>
In-Reply-To: <527095.rc3341687895@nixpkgs.nixlore.dev>
References: <527095@nixpkgs.nixlore.dev> <527095.rc3341687895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527095#discussion_r3341723903
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch-memory-saver/default.nix b/pkgs/development/python-modules/torch-memory-saver/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace-fail lib64 lib
> +  '';
> +
> +  build-system = [
> +    setuptools
> +  ];

There also is an error `pynvml.NVMLError_LibraryNotFound: NVML Shared Library Not Found`, but that one comes from nvidia-ml-py.
