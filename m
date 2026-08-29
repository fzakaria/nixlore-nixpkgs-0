From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages.kapla: init at 0.4.0
Date: Sat, 29 Aug 2026 14:09:27 +0000
Message-ID: <556069.rc3886782420@nixpkgs.nixlore.dev>
In-Reply-To: <556069.patch.960f7afba874@nixpkgs.nixlore.dev>
References: <556069@nixpkgs.nixlore.dev> <556069.patch.960f7afba874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556069#discussion_r3886782420
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/base32/default.nix b/pkgs/development/ocaml-modules/base32/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  doCheck = true;
> +  checkInputs = [
> +    alcotest
> +    qcheck
> +    qcheck-alcotest
> +  ];
> +
> +  meta = {

also set ngi team where applicable
