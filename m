From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] loops-server: init at 1.0.0-beta.14; nixos/loops-server: init
Date: Fri, 28 Aug 2026 01:58:46 +0000
Message-ID: <548899.rc3877324491@nixpkgs.nixlore.dev>
In-Reply-To: <548899.patch.186c4d8d847a@nixpkgs.nixlore.dev>
References: <548899@nixpkgs.nixlore.dev> <548899.patch.186c4d8d847a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548899#discussion_r3877324491
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/loops-server.nix b/nixos/tests/loops-server.nix
> @@ -0,0 +1,100 @@
> [...]
> +        f"curl -sSf "
> +        f"-c /tmp/cookies.txt -b /tmp/cookies.txt "
> +        f"-X POST http://server/login "
> +        f"-H 'Content-Type: application/json' "
> +        f"-H 'Accept: application/json' "
> +        f"-H 'X-Requested-With: XMLHttpRequest' "
> +        f"-H 'X-XSRF-TOKEN: {csrf_token}' "
> +        f"-d '{{\"email\":\"admin@example.org\","

json.dumps on dict?
