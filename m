From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [Backport staging-26.05] shadow: 4.19.4 -> 4.20.4, add tests, modernize
Date: Mon, 23 Nov 2026 22:26:42 +0000
Message-ID: <591949.rc4672861368@nixpkgs.nixlore.dev>
In-Reply-To: <591949.patch.e8517aff5050@nixpkgs.nixlore.dev>
References: <591949@nixpkgs.nixlore.dev> <591949.patch.e8517aff5050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591949#discussion_r4672861368
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/shadow/system.nix b/nixos/tests/shadow/system.nix
> @@ -0,0 +1,149 @@
> [...]
> +  ]);
> +
> +  shadowHostName = "shadowhost";
> +in
> +{
> +  name = "shadow-system-tests";
> +
> +  meta.maintainers = with pkgs.lib.maintainers; [ joaosreis ];

this maintainer-list entry doesn't exist on stable fwict
