From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scanservjs: package the backend with the frontend
Date: Sun, 07 Jun 2026 16:36:34 +0000
Message-ID: <492318.rc3369711010@nixpkgs.nixlore.dev>
In-Reply-To: <492318.patch.ce48d7f109ab@nixpkgs.nixlore.dev>
References: <492318@nixpkgs.nixlore.dev> <492318.patch.ce48d7f109ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492318#discussion_r3369711010
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/scanservjs.nix b/nixos/modules/services/hardware/scanservjs.nix
> @@ -71,15 +69,17 @@ in
> [...]
> +            type = lib.types.str;
> +            description = "The IP to listen on.";
> +            default = "127.0.0.1";
> +          };
> +          port = lib.mkOption {
> +            type = lib.types.port;
> +            description = "The port to listen on.";
> +            default = 8080;

Isn't all of this just formatting changes? (Please don't mix formatting changes with functional ones.)
