From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] warpgate: 0.26.1 -> 0.28.4
Date: Sun, 13 Sep 2026 12:44:48 +0000
Message-ID: <555116.rc3999644974@nixpkgs.nixlore.dev>
In-Reply-To: <555116.patch.a2cba672c94f@nixpkgs.nixlore.dev>
References: <555116@nixpkgs.nixlore.dev> <555116.patch.a2cba672c94f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555116#discussion_r3999644974
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/warpgate.nix b/nixos/tests/warpgate.nix
> @@ -43,6 +49,12 @@
> [...]
>      machine3.wait_for_unit("warpgate.service")
>      machine3.wait_for_open_port(443)
> +    machine3.wait_for_open_port(2222)
> +    machine3.wait_for_open_port(3389)
> +    machine3.wait_for_open_port(5900)
> +    machine3.wait_for_open_port(33306)
> +    machine3.wait_for_open_port(55432)
> +    machine3.wait_for_open_port(8443)

not a blocker, but a nice to have: comments describing what each port corresponds to
