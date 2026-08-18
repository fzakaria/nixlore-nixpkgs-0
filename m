From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocaml-solo5: init at 1.3.3
Date: Tue, 18 Aug 2026 16:54:37 +0000
Message-ID: <553960.rc3806177022@nixpkgs.nixlore.dev>
In-Reply-To: <553960.rc3806089593@nixpkgs.nixlore.dev>
References: <553960@nixpkgs.nixlore.dev> <553960.rc3806089593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553960#discussion_r3806177022
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-solo5/default.nix b/pkgs/development/ocaml-modules/ocaml-solo5/default.nix
> @@ -0,0 +1,142 @@
> [...]
> +      doCheck = true;
> +      checkPhase = ''
> +        runHook preCheck
> +        dune runtest
> +        runHook postCheck
> +      '';
> +
> +      installPhase = ''

~~the unikernel is already executed in `dune runtest` so not needed~~ need to specify alias
