From: "dvn0" <dvn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anarch-re: init at z2
Date: Tue, 29 Jul 2025 13:11:42 +0000
Message-ID: <429114.rc2239792515@nixpkgs.nixlore.dev>
In-Reply-To: <429114.rc2237858004@nixpkgs.nixlore.dev>
References: <429114@nixpkgs.nixlore.dev> <429114.rc2237858004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429114#discussion_r2239792515
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anarch-re/package.nix b/pkgs/by-name/an/anarch-re/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "anarch-re";
> +  version = "2";
> +
> +  src = fetchFromSourcehut {
> +    owner = "~marcin-serwin";
> +    repo = "anarch-re";
> +    rev = "z${finalAttrs.version}";

That does not work. See: https://nixos.org/manual/nixpkgs/stable/#fetchfromsourcehut
