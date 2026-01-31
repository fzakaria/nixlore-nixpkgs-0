From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/scx-loader: init scx-loader at 1.1.1
Date: Sat, 31 Jan 2026 15:28:46 +0000
Message-ID: <483360.r3732811109@nixpkgs.nixlore.dev>
In-Reply-To: <483360@nixpkgs.nixlore.dev>
References: <483360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483360#pullrequestreview-3732811109
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did more testing and left a few more comments (I also added a comment about the default config, but I cannot unresolve it for some reasons), I think this will be good to go once they are resolved.

@JohnRTitor since `scx-loader` now uses polkit for authentication, I think there is no longer a reason to block this.

Also, both the service and package lacks a maintainer field. I'm willing to maintain both and would like to know if you also wish to co-maintain this, in which case we can just inherit maintainers from `pkgs.scx.full.meta`.
