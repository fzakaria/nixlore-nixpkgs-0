From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scanservjs: package the backend with the frontend
Date: Fri, 24 Apr 2026 17:19:37 +0000
Message-ID: <492318.rc3139280492@nixpkgs.nixlore.dev>
In-Reply-To: <492318.rc2840998063@nixpkgs.nixlore.dev>
References: <492318@nixpkgs.nixlore.dev> <492318.rc2840998063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492318#discussion_r3139280492
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/scanservjs.nix b/nixos/modules/services/hardware/scanservjs.nix
> @@ -71,15 +71,23 @@ in
> [...]
> +            default = "127.0.0.1";
> +          };
> +          port = lib.mkOption {
> +            type = lib.types.port;
> +            description = "The port to listen on.";
> +            default = 8080;
> +          };
> +          previewDirectory = lib.mkOption {

That option does not exist? Check the latest commit.
