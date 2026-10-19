From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/affine-server: init
Date: Mon, 19 Oct 2026 22:09:15 +0000
Message-ID: <573013.rc4319379094@nixpkgs.nixlore.dev>
In-Reply-To: <573013.patch.2cf841c48990@nixpkgs.nixlore.dev>
References: <573013@nixpkgs.nixlore.dev> <573013.patch.2cf841c48990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573013#discussion_r4319379094
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/affine-server.nix b/nixos/tests/affine-server.nix
> @@ -0,0 +1,128 @@
> [...]
> +        finally:
> +            service.stop()
> +      '';
> +in
> +
> +{
> +  name = "affine-server";
> +  requiredFeatures.kvm = false;

is this intentional? I think this might make the test take much longer considering the headless firefox
