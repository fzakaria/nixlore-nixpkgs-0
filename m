From: "karlbeecken" <karlbeecken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prime-server: 0.7.0 -> 0.13.1
Date: Thu, 13 Aug 2026 16:00:46 +0000
Message-ID: <547724.rc3776968254@nixpkgs.nixlore.dev>
In-Reply-To: <547724.rc3775032954@nixpkgs.nixlore.dev>
References: <547724@nixpkgs.nixlore.dev> <547724.rc3775032954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547724#discussion_r3776968254
X-GitHub-Login: karlbeecken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prime-server/package.nix b/pkgs/by-name/pr/prime-server/package.nix
> @@ -8,33 +8,51 @@
> [...]
> +        ];
> +      }
> +      ''
> +        prime_serverd tcp://127.0.0.1:8001 1 0 &
> +        pid=$!
> +        trap 'kill $pid' EXIT
> +
> +        sleep 1

done
