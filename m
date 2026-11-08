From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellystat: init module
Date: Sun, 08 Nov 2026 03:22:37 +0000
Message-ID: <552946.rc4504844614@nixpkgs.nixlore.dev>
In-Reply-To: <552946.rc4502533314@nixpkgs.nixlore.dev>
References: <552946@nixpkgs.nixlore.dev> <552946.rc4502533314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552946#discussion_r4504844614
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/jellystat.nix b/nixos/tests/jellystat.nix
> @@ -0,0 +1,55 @@
> [...]
> +        )
> +
> +    with subtest("user can be created and log in"):
> +        creds = json.dumps({"username": "admin", "password": "admin"})
> +        machine.succeed(
> +            f"curl --fail -s -H 'Content-Type: application/json' -d '{creds}' "
> +            "http://localhost:3000/auth/createuser"
> +        )

Yeah exactly, it's why the username and password is admin
