From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: copy config instead of symlinking to nix store
Date: Fri, 20 Feb 2026 22:10:14 +0000
Message-ID: <482534.c3937396475@nixpkgs.nixlore.dev>
In-Reply-To: <482534@nixpkgs.nixlore.dev>
References: <482534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482534#issuecomment-3937396475
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. In another PR of mine I received feedback that tmpfiles is preferred over install/cp: https://github.com/NixOS/nixpkgs/pull/483956#discussion_r2812776172. 

Same applies here I assume. Probably tmpfiles can simply be changed from symlinking to copying?
