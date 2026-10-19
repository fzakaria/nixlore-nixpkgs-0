From: "Vagahbond" <Vagahbond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/affine-server: init
Date: Mon, 19 Oct 2026 23:58:06 +0000
Message-ID: <573013.rc4320083906@nixpkgs.nixlore.dev>
In-Reply-To: <573013.rc4319379094@nixpkgs.nixlore.dev>
References: <573013@nixpkgs.nixlore.dev> <573013.rc4319379094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573013#discussion_r4320083906
X-GitHub-Login: Vagahbond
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

Test would not run locally on my mac or on my build server. 
Removing it, and fingers crossed for CI ! :)
