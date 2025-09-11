From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.conan: init at 0.0.6
Date: Thu, 11 Sep 2025 09:55:55 +0000
Message-ID: <441127.rc2339881192@nixpkgs.nixlore.dev>
In-Reply-To: <441127.rc2329856625@nixpkgs.nixlore.dev>
References: <441127@nixpkgs.nixlore.dev> <441127.rc2329856625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441127#discussion_r2339881192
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

I think you are right, but your complaint should rather be addressed upstream.
