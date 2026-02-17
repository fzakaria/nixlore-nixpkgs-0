From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: add compat for IP SANs to minica fallback
Date: Tue, 17 Feb 2026 00:00:24 +0000
Message-ID: <479212.rc2814424542@nixpkgs.nixlore.dev>
In-Reply-To: <479212.rc2680875246@nixpkgs.nixlore.dev>
References: <479212@nixpkgs.nixlore.dev> <479212.rc2680875246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479212#discussion_r2814424542
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/acme/http01-builtin.nix b/nixos/tests/acme/http01-builtin.nix
> @@ -300,6 +305,7 @@ in
>            builtin.wait_for_unit("renew-triggered.target")
>  
>            check_issuer(builtin, cert, "pebble")
> +          check_ip(builtin, cert, ip)

Are you talking about IP SANs? Per the usage I posted in the top post it should.

I think what I was saying here is that it doesn't work when asking for it with a CSR. 🤔
