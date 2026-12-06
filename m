From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvmetcfg: 0.1.0 -> 0.2.0
Date: Sun, 06 Dec 2026 13:25:06 +0000
Message-ID: <585870.rc4816956095@nixpkgs.nixlore.dev>
In-Reply-To: <585870.patch.70ce1246eb81@nixpkgs.nixlore.dev>
References: <585870@nixpkgs.nixlore.dev> <585870.patch.70ce1246eb81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585870#discussion_r4816956095
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nvmetcfg.nix b/nixos/tests/nvmetcfg.nix
> @@ -35,11 +35,13 @@
>          server.succeed("nvmet namespace add ${subsystem} 1 /dev/vdb")
>  
>        with subtest("Bind subsystem to port"):
> +        server.systemctl("start network-online.target")

does this not happen automatically?
