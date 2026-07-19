From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wanderer: init at 0.21.0, nixos/wanderer: init
Date: Sun, 19 Jul 2026 00:39:56 +0000
Message-ID: <445238.rc3609505620@nixpkgs.nixlore.dev>
In-Reply-To: <445238.patch.fba87d975320@nixpkgs.nixlore.dev>
References: <445238@nixpkgs.nixlore.dev> <445238.patch.fba87d975320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445238#discussion_r3609505620
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wanderer/package.nix b/pkgs/by-name/wa/wanderer/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    inherit version;
> +    pname = "wanderer-web";
> +
> +    src = "${src}/web";
> +    npmDepsHash = "sha256-nJD5cf+PG8etjl/z3FUtGyygiBgGuhjtFe54buDSqm8=";
> +
> +    makeCacheWritable = true;
> +    npmFlags = [ "--legacy-peer-deps" ];

Can you check if setting `npmDepsFetcherVersion = 2;` removes the need for this?
