From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocaml-solo5: init at 1.3.3
Date: Tue, 18 Aug 2026 16:10:46 +0000
Message-ID: <553960.rc3805865603@nixpkgs.nixlore.dev>
In-Reply-To: <553960.rc3805679013@nixpkgs.nixlore.dev>
References: <553960@nixpkgs.nixlore.dev> <553960.rc3805679013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553960#discussion_r3805865603
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-solo5/default.nix b/pkgs/development/ocaml-modules/ocaml-solo5/default.nix
> @@ -0,0 +1,147 @@
> [...]
> +      changelog = "https://raw.githubusercontent.com/mirage/ocaml-solo5/v${finalAttrs.version}/CHANGES.md";
> +      license = lib.licenses.mit;
> +      maintainers = [ lib.maintainers.stepbrobd ];
> +      teams = [ lib.teams.ngi ];
> +      platforms = [
> +        "aarch64-linux"
> +        "x86_64-linux"
> +      ];

technically x86_64-freebsd is supported but i don't want to spend the energy to test it
