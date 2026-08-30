From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages.kapla: init at 0.4.0
Date: Sun, 30 Aug 2026 15:33:02 +0000
Message-ID: <556069.rc3889775993@nixpkgs.nixlore.dev>
In-Reply-To: <556069.patch.642e37001523@nixpkgs.nixlore.dev>
References: <556069@nixpkgs.nixlore.dev> <556069.patch.642e37001523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556069#discussion_r3889775993
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kapla.nix b/nixos/tests/kapla.nix
> @@ -0,0 +1,31 @@
> [...]
> +  _class = "nixosTest";
> +  name = "kapla";
> +
> +  nodes.machine =
> +    { pkgs, ... }:
> +    {
> +      environment.systemPackages = [
> +        pkgs.ocamlPackages.kapla

i think this should be moved to the module instead as systemPackage = [ cfg.package ]
