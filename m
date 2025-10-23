From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alacritty{-graphics}: 0.15.1 -> 0.16.0
Date: Thu, 23 Oct 2025 13:08:53 +0000
Message-ID: <453142.c3436850291@nixpkgs.nixlore.dev>
In-Reply-To: <453142@nixpkgs.nixlore.dev>
References: <453142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453142#issuecomment-3436850291
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it would be better to decouple the two derivations so that they can evolve independently. We could still have a `common.nix` to deduplicate most of the code, but ideally we don't need to wait for the fork to update before we can bump alacritty.
