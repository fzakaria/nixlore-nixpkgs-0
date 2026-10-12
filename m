From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vllm-tt-plugin: init at 0.1.0-unstable-2026-10-09
Date: Mon, 12 Oct 2026 16:25:20 +0000
Message-ID: <569767.rc4250213128@nixpkgs.nixlore.dev>
In-Reply-To: <569767.rc4239107835@nixpkgs.nixlore.dev>
References: <569767@nixpkgs.nixlore.dev> <569767.rc4239107835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569767#discussion_r4250213128
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ttnn/default.nix b/pkgs/development/python-modules/ttnn/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +  ];
> +
> +  postInstall = ''
> +    mkdir -p $out/${python.sitePackages}/ttnn/runtime
> +    ln -s ${tt-metal'.sfpi} $out/${python.sitePackages}/ttnn/runtime/sfpi
> +  '';
> +
> +  pythonImportsCheck = [ "ttnn" ];

Example: https://github.com/NixOS/nixpkgs/blob/3ac1760a71b8ce49af8dba54d82de87a5bd00877/pkgs/development/python-modules/lightwave2/default.nix#L23-L24
