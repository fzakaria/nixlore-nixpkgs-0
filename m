From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.xkbcommon: init at 0.1.0
Date: Tue, 11 Aug 2026 10:36:44 +0000
Message-ID: <551222.rc3757188069@nixpkgs.nixlore.dev>
In-Reply-To: <551222.patch.b82a10be9b87@nixpkgs.nixlore.dev>
References: <551222@nixpkgs.nixlore.dev> <551222.patch.b82a10be9b87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551222#discussion_r3757188069
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/xkbcommon/default.nix b/pkgs/development/ocaml-modules/xkbcommon/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  libxkbcommon,
> +  pkg-config,
> +}:
> +ocamlPackages.buildDunePackage {
> +  pname = "xkbcommon";
> +  version = "0.1.0";
> +
> +  duneVersion = "3";

Not needed
