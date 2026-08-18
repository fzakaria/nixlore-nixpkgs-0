From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocaml-solo5: init at 1.3.3
Date: Tue, 18 Aug 2026 16:55:53 +0000
Message-ID: <553960.rc3806184919@nixpkgs.nixlore.dev>
In-Reply-To: <553960.rc3806070328@nixpkgs.nixlore.dev>
References: <553960@nixpkgs.nixlore.dev> <553960.rc3806070328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553960#discussion_r3806184919
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-solo5/default.nix b/pkgs/development/ocaml-modules/ocaml-solo5/default.nix
> @@ -0,0 +1,142 @@
> [...]
> +
> +      __structuredAttrs = true;
> +
> +      nativeBuildInputs = [ finalAttrs.finalPackage ];
> +
> +      buildInputs = [ fmt ];
> +
> +      env.MODE = "spt";

for this i think i'd go with making this 2 passthru tests and gate hvt with kvm (not needed for build but required in dune runtest)
