From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nebula: 1.10.0 -> 1.10.2
Date: Sat, 24 Jan 2026 23:22:25 +0000
Message-ID: <480761.rc2724698170@nixpkgs.nixlore.dev>
In-Reply-To: <480761.patch.e403c206363f@nixpkgs.nixlore.dev>
References: <480761@nixpkgs.nixlore.dev> <480761.patch.e403c206363f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480761#discussion_r2724698170
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nebula/connectivity.nix b/nixos/tests/nebula/connectivity.nix
> @@ -445,8 +445,9 @@ in
>        allowAny.fail("ping -c3 -W1 10.0.100.1")
>        allowAny.fail("ping -c3 -W1 2001:db8::4")
>        ${allowTrafficBetweenV4 "lighthouse" "allowAny"}
> -      allowAny.wait_until_succeeds("ping -c1 -W1 10.0.100.1", timeout=10)
> -      allowAny.wait_until_succeeds("ping -c1 -W1 10.0.100.4", timeout=10)
> +      allowAny.wait_until_succeeds("ping -c1 -W1 192.168.1.1", timeout=10)

What's this addition for?
