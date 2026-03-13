From: "Quincunx271" <Quincunx271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild list-generations -p <profile>` no longer works.
Date: Fri, 13 Mar 2026 05:38:41 +0000
Message-ID: <499474.c4052897852@nixpkgs.nixlore.dev>
In-Reply-To: <499474@nixpkgs.nixlore.dev>
References: <499474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499474#issuecomment-4052897852
X-GitHub-Login: Quincunx271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, through `realpath $(which nixos-rebuild)`, I discovered that `nixos-rebuild` is from `nixos-rebuild-ng`. If I use `nixos-rebuild` package, the profile works.
