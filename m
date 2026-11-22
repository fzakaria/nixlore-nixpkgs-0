From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postfix: run `postmap` with `-o` in the setup
Date: Sun, 22 Nov 2026 10:32:58 +0000
Message-ID: <591665.c7077864095@nixpkgs.nixlore.dev>
In-Reply-To: <591665@nixpkgs.nixlore.dev>
References: <591665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591665#issuecomment-7077864095
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti postfix today fails in guests mounting the host's nix store without mapping root's uid to the guest. this currently appears the standard way that mounts are done at least in incus (also filed from their end as https://github.com/lxc/incus/pull/4447).
