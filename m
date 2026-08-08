From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez-headers: add bluez to passthru.tests
Date: Sat, 08 Aug 2026 13:12:43 +0000
Message-ID: <550467.rc3740730383@nixpkgs.nixlore.dev>
In-Reply-To: <550467.patch.dfa0d040f7f0@nixpkgs.nixlore.dev>
References: <550467@nixpkgs.nixlore.dev> <550467.patch.dfa0d040f7f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550467#discussion_r3740730383
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bluez-headers/package.nix b/pkgs/by-name/bl/bluez-headers/package.nix
> @@ -28,6 +29,10 @@ stdenv.mkDerivation (finalAttrs: {
>      cp -rv lib/* "$out/include/"
>    '';
>  
> +  passthru.tests = {
> +    inherit bluez;
> +  };

Hmm maybe it is worth providing some comment context on why it may break bluez? What do you think?
