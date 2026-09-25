From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] grist-core: init at 1.7.19
Date: Fri, 25 Sep 2026 08:31:00 +0000
Message-ID: <566754.rc4102701381@nixpkgs.nixlore.dev>
In-Reply-To: <566754.patch.94783c7eb265@nixpkgs.nixlore.dev>
References: <566754@nixpkgs.nixlore.dev> <566754.patch.94783c7eb265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566754#discussion_r4102701381
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/friendly-traceback/default.nix b/pkgs/development/python-modules/friendly-traceback/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  executing,
> +  pure-eval,
> +  stack-data,
> +}:
> +
> +buildPythonPackage {
> +  pname = "friendly-traceback";
> +  version = "unstable-2025-04-13";

There is a new scheme for unstable version. https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
