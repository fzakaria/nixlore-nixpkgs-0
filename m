From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] loops-server: init at 1.0.0-beta.14; nixos/loops-server: init
Date: Fri, 28 Aug 2026 01:58:27 +0000
Message-ID: <548899.rc3877322387@nixpkgs.nixlore.dev>
In-Reply-To: <548899.patch.186c4d8d847a@nixpkgs.nixlore.dev>
References: <548899@nixpkgs.nixlore.dev> <548899.patch.186c4d8d847a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548899#discussion_r3877322387
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/loops-server.nix b/nixos/tests/loops-server.nix
> @@ -0,0 +1,100 @@
> [...]
> +        "| sed 's/%3D/=/g'"
> +    ).strip()
> +
> +    assert csrf_token, "failed to obtain XSRF-TOKEN"
> +
> +    # log in with default credentials
> +    login_result = server.succeed(
> +        f"curl -sSf "

doesnt this function allow one to pass command as list?
