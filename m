From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cliff: use unversioned cmd2
Date: Sun, 15 Nov 2026 08:59:35 +0000
Message-ID: <588344.rc4577746297@nixpkgs.nixlore.dev>
In-Reply-To: <588344.patch.eb1378e04cdc@nixpkgs.nixlore.dev>
References: <588344@nixpkgs.nixlore.dev> <588344.patch.eb1378e04cdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588344#discussion_r4577746297
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -174,6 +174,7 @@ mapAliases {
>    cirq-rigetti = throw "cirq-rigetti was removed because it is no longer provided by upstream"; # added 2025-09-13
>    claripy = throw "'claripy' has been merged into 'angr'"; # Added 2026-09-27
>    class-registry = throw "'class-registry' has been renamed to/replaced by 'phx-class-registry'"; # Converted to throw 2025-10-29
> +  cmd2_4 = cmd2; # added 2026-11-14

maybe we can keep 2.4 if @teto willing to maintain it
