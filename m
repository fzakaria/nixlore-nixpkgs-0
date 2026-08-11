From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qaul, qauld: init at 2.0.0-rc.6
Date: Tue, 11 Aug 2026 14:14:55 +0000
Message-ID: <549249.rc3758734524@nixpkgs.nixlore.dev>
In-Reply-To: <549249.rc3756638077@nixpkgs.nixlore.dev>
References: <549249@nixpkgs.nixlore.dev> <549249.rc3756638077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549249#discussion_r3758734524
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/qauld.nix b/nixos/tests/qauld.nix
> @@ -0,0 +1,119 @@
> [...]
> +    wait_daemon(alice)
> +    wait_daemon(bob)
> +
> +    alice_id = node_info(alice)["node_id"]
> +    bob_id = node_info(bob)["node_id"]
> +    assert alice_id and bob_id and alice_id != bob_id
> +
> +    bob.succeed("ping -c1 -W5 ${aliceIp}")

How can I do that?

Like how can I set up stuff so machines can't connect directly but can through qaul?
