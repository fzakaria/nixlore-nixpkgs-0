From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/frp: add 'extraConfig' option
Date: Sat, 13 Jun 2026 19:40:57 +0000
Message-ID: <507312.rc3408506956@nixpkgs.nixlore.dev>
In-Reply-To: <507312.patch.693faedb738c@nixpkgs.nixlore.dev>
References: <507312@nixpkgs.nixlore.dev> <507312.patch.693faedb738c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507312#discussion_r3408506956
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/frp.nix b/nixos/tests/frp.nix

It's one thing to add extra config, another to exercise that it gets applied.

Can we add a small test to check that the range works?
