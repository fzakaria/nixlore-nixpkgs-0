From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/acl: init
Date: Sat, 13 Dec 2025 15:46:27 +0000
Message-ID: <462597.rc2616377598@nixpkgs.nixlore.dev>
In-Reply-To: <462597.patch.1bb71bca9f43@nixpkgs.nixlore.dev>
References: <462597@nixpkgs.nixlore.dev> <462597.patch.1bb71bca9f43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462597#discussion_r2616377598
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/acl.nix b/nixos/tests/acl.nix
> @@ -0,0 +1,33 @@
> [...]
> +  vmTools,
> +  perl,
> +  coreutils,
> +  acl,
> +}:
> +# Can't run this within a VM because tests require root access
> +# Can't easily use a standard VM test because we need to have access to intermediate build results
> +vmTools.runInLinuxVM (

Now using the same approach as in https://github.com/NixOS/nixpkgs/pull/467255, making this entire thing much simpler!
