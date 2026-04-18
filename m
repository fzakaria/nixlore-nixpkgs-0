From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hickory-dns: 0.25.2 -> 0.26.0, enable features and tests
Date: Sat, 18 Apr 2026 12:38:39 +0000
Message-ID: <510644.rc3105157876@nixpkgs.nixlore.dev>
In-Reply-To: <510644.rc3104905846@nixpkgs.nixlore.dev>
References: <510644@nixpkgs.nixlore.dev> <510644.rc3104905846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510644#discussion_r3105157876
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hickory-dns/package.nix b/pkgs/by-name/hi/hickory-dns/package.nix
> @@ -1,44 +1,95 @@
> [...]
> +  buildFeatures = [
> +    "blocklist"
> +    "dnssec-ring"
> +    "h3-ring"
> +    "https-ring"
> +    "quic-ring"
> +    "recursor"
> +    "rustls-platform-verifier"

I agree those are nice, but since this is ready to go and the systemd change requires a module change, I’m going to defer to a separate PR.
