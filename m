From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinnacle: init at 0.2.4
Date: Mon, 26 Jan 2026 20:40:19 +0000
Message-ID: <482695.rc2729173707@nixpkgs.nixlore.dev>
In-Reply-To: <482695@nixpkgs.nixlore.dev>
References: <482695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482695#discussion_r2729173707
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pinnacle/pinnacle-lua-config.nix b/pkgs/by-name/pi/pinnacle/pinnacle-lua-config.nix
> @@ -0,0 +1,14 @@
> [...]
> +  (removeAttrs args [ "lua-client-api" ])
> +  // {
> +    propagatedBuildInputs = [
> +      lua5_4
> +      lua-client-api
> +    ];
> +  }
> +)

lua packages usually live in pkgs/development/lua-modules/generated-packages.nix. This doesn't seem to to do anything, can't other software use `lua-client-api`  directly ?
