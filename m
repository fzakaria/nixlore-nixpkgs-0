From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/eval-config: move pkgsModule into baseModules
Date: Sat, 02 Aug 2025 12:47:58 +0000
Message-ID: <430356.c3146484618@nixpkgs.nixlore.dev>
In-Reply-To: <430356@nixpkgs.nixlore.dev>
References: <430356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430356#issuecomment-3146484618
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For an alternate set of base modules I would recommend the minimal entrypoint in the NixOS library: `lib.nixos` in the flake or `<nixpkgs/nixos/lib>` otherwise.
Either that, or you could pick between the misc/nixpkgs module or the read-only one, but yeah, for this entrypoint you'll need to provide one. It didn't need to be this complicated, but that's what a long history does.
