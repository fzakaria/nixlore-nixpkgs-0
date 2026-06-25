From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-authentication-service: init
Date: Thu, 25 Jun 2026 09:25:57 +0000
Message-ID: <527621.rc3473285250@nixpkgs.nixlore.dev>
In-Reply-To: <527621@nixpkgs.nixlore.dev>
References: <527621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527621#discussion_r3473285250
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix/matrix-authentication-service-upstream.nix b/nixos/tests/matrix/matrix-authentication-service-upstream.nix
> @@ -0,0 +1,535 @@
> [...]
> +    import re
> +
> +
> +    COOKIES = "-c /tmp/cookies.txt -b /tmp/cookies.txt"
> +
> +
> +    def follow(url, *opts):
> +        """GET/POST `url` (with cookies) and return the Location it redirects to."""

@skowalak so you explained to me how yo uactually need the URL and then send a POST against it in some cases. Maybe expand on that a bit?
