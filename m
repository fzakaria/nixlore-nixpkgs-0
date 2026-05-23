From: "state-plumber" <state-plumber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modular-services: add portable `process.environment`
Date: Sat, 23 May 2026 10:45:52 +0000
Message-ID: <518860.rc3292600573@nixpkgs.nixlore.dev>
In-Reply-To: <518860.patch.608690995f21@nixpkgs.nixlore.dev>
References: <518860@nixpkgs.nixlore.dev> <518860.patch.608690995f21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518860#discussion_r3292600573
X-GitHub-Login: state-plumber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/services/service.nix b/lib/services/service.nix
> @@ -46,7 +46,32 @@ in
>            Command filename and arguments for starting this service.
>            This is a raw command-line that should not contain any shell escaping.
>            If expansion of environmental variables is required then use
> -          a shell script or `importas` from `pkgs.execline`.
> +          a shell script or `imports` from `pkgs.execline`.

It really is [importas](https://skarnet.org/software/execline/importas.html).
