From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] json-patch: init at 5.9.11
Date: Wed, 04 Feb 2026 19:02:37 +0000
Message-ID: <486944.rc2765553368@nixpkgs.nixlore.dev>
In-Reply-To: <486944.patch.acc54a1ed1f3@nixpkgs.nixlore.dev>
References: <486944@nixpkgs.nixlore.dev> <486944.patch.acc54a1ed1f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486944#discussion_r2765553368
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/json-patch/package.nix b/pkgs/by-name/js/json-patch/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    hash = "sha256-lRgz3Bw2mwQSfXvXmKUcWfexEf3YHBFy47tqWB6lzWs=";
> +  };
> +
> +  modRoot = "v5";
> +
> +  vendorHash = "sha256-W6XVd68MS0ungMgam8jefYMVhyiN6/DB+bliFzs2rdk=";
> +
> +  ldflags = [ "-s" ];

Maybe add 

`env.CGO_ENABLED = 0;`

Seems like it doesn't need CGO.

Otherwise looks good, thanks!
