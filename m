From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.conan: init at 0.0.6
Date: Wed, 10 Sep 2025 05:22:54 +0000
Message-ID: <441127.rc2335589294@nixpkgs.nixlore.dev>
In-Reply-To: <441127.rc2329856625@nixpkgs.nixlore.dev>
References: <441127@nixpkgs.nixlore.dev> <441127.rc2329856625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441127#discussion_r2335589294
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/conan/lwt.nix b/pkgs/development/ocaml-modules/conan/lwt.nix
> @@ -0,0 +1,30 @@
> [...]
> +  crowbar,
> +  fmt,
> +  rresult,
> +}:
> +
> +buildDunePackage {
> +  pname = "conan-lwt";
> +  inherit (conan) version src meta;

Do you have suggestions for the concrete values?
