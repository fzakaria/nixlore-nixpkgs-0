From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-authentication-service: init
Date: Thu, 25 Jun 2026 10:50:57 +0000
Message-ID: <527621.rc3473801982@nixpkgs.nixlore.dev>
In-Reply-To: <527621@nixpkgs.nixlore.dev>
References: <527621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527621#discussion_r3473801982
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix/matrix-authentication-service-upstream.nix b/nixos/tests/matrix/matrix-authentication-service-upstream.nix
> @@ -0,0 +1,445 @@
> [...]
> +  loginCodeVerifier = "5kaYTTNVVehUrtJ8xi72ogdfwX8vxHMb3jEUBjyWcXQ";
> +  loginCodeChallenge = "FbNLCROaJHe4LJQ7FEm7XjqDoWazb3emTE89x6Nx0Ng";
> +in
> +{
> +
> +  name = "matrix-authentication-service-upstream";
> +  meta = {
> +    inherit (pkgs.matrix-synapse.meta) maintainers;

I'd prefer to either have the matrix team here or the list of package / module maintainers.
