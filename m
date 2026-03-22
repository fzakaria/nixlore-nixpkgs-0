From: "gigamonster256" <gigamonster256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.uploadserver: init at 6.0.1
Date: Sun, 22 Mar 2026 05:00:13 +0000
Message-ID: <502032.rc2970991656@nixpkgs.nixlore.dev>
In-Reply-To: <502032.rc2970665991@nixpkgs.nixlore.dev>
References: <502032@nixpkgs.nixlore.dev> <502032.rc2970665991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502032#discussion_r2970991656
X-GitHub-Login: gigamonster256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uploadserver/default.nix b/pkgs/development/python-modules/uploadserver/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchPypi {
> +    inherit (finalAttrs) pname version;
> +    hash = "sha256-sFuyY2nmpCh49lxr4X6LKQO9iPI/tObWXCvZlLzwbpQ=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ httpserver ];

confused httpserver with python's builtin http.server
