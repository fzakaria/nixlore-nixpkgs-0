From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nebula: 1.10.0 -> 1.10.2
Date: Fri, 06 Feb 2026 20:12:56 +0000
Message-ID: <480761.rc2775836716@nixpkgs.nixlore.dev>
In-Reply-To: <480761.rc2724698170@nixpkgs.nixlore.dev>
References: <480761@nixpkgs.nixlore.dev> <480761.rc2724698170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480761#discussion_r2775836716
X-GitHub-Login: herbetom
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

Ah, sorry for never replying.

It's not really needed but i just wanted to make sure that the underlay is actually working at this point because this seemed like the step where it always failed.
