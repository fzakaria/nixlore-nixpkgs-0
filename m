From: "arikgrahl" <arikgrahl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkdns: init at 0.7.1
Date: Wed, 17 Dec 2025 21:16:03 +0000
Message-ID: <471386.rc2628678753@nixpkgs.nixlore.dev>
In-Reply-To: <471386.rc2628512233@nixpkgs.nixlore.dev>
References: <471386@nixpkgs.nixlore.dev> <471386.rc2628512233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471386#discussion_r2628678753
X-GitHub-Login: arikgrahl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkdns/package.nix b/pkgs/by-name/pk/pkdns/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  cargoHash = "sha256-sbJb+rdrabmbHsv9ijc/APvTtRrZHSrgAlSPzYrgLTc=";
> +
> +  # skip tests, which rely on an external network
> +  checkFlags = [
> +    "--skip=dns_over_https"
> +    "--skip=external_ip"
> +    "--skip=resolution::dns_socket"
> +    "--skip=resolution::dns_socket"

Of course not :sweat_smile: 
Good catch, thank you!
I have fixed it.
