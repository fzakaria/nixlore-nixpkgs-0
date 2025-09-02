From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Tue, 02 Sep 2025 01:44:40 +0000
Message-ID: <433247.rc2314743324@nixpkgs.nixlore.dev>
In-Reply-To: <433247.patch.5a204b9df5b8@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev> <433247.patch.5a204b9df5b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#discussion_r2314743324
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cadquery-ocp/default.nix b/pkgs/development/python-modules/cadquery-ocp/default.nix
> @@ -0,0 +1,301 @@
> [...]
> +      NCollection.exclude_class_template_methods = [
> +        ".*::begin"
> +        ".*::end"
> +        ".*::cbegin"
> +        ".*::cend"
> +      ];
> +
> +      AdvApp2Var.exclude_classes = [ "AdvApp2Var_MathBase" ];

These config changes are also from recent revisions upstream, they're the minimum set required for a successful LLVM 20 build of OCP 7.8.
