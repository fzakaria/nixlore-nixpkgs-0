From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: add compat for IP SANs to minica fallback
Date: Tue, 10 Mar 2026 22:19:31 +0000
Message-ID: <479212.rc2914804804@nixpkgs.nixlore.dev>
In-Reply-To: <479212.rc2680875246@nixpkgs.nixlore.dev>
References: <479212@nixpkgs.nixlore.dev> <479212.rc2680875246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479212#discussion_r2914804804
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/acme/http01-builtin.nix b/nixos/tests/acme/http01-builtin.nix
> @@ -300,6 +305,7 @@ in
>            builtin.wait_for_unit("renew-triggered.target")
>  
>            check_issuer(builtin, cert, "pebble")
> +          check_ip(builtin, cert, ip)

Doing a review at midnight was a _terrible_ idea on my part - it looks like I confused CSRs and SANs somehow. Sorry about that!
