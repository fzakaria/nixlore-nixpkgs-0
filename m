From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: add withPlugins
Date: Thu, 11 Jun 2026 09:43:28 +0000
Message-ID: <529920.rc3394865429@nixpkgs.nixlore.dev>
In-Reply-To: <529920.rc3391245842@nixpkgs.nixlore.dev>
References: <529920@nixpkgs.nixlore.dev> <529920.rc3391245842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529920#discussion_r3394865429
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packer/extra/mk-packer-plugin.nix b/pkgs/by-name/pa/packer/extra/mk-packer-plugin.nix
> @@ -0,0 +1,87 @@
> [...]
> +  buildGoModule,
> +  versionCheckHook,
> +  nix-update-script,
> +}:
> +
> +lib.extendMkDerivation {
> +  constructDrv = buildGoModule;
> +  extendDrvArgs =

Thanks for the explanation, I wasn't aware of that.
