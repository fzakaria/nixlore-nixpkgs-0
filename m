From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmysofa: enable tests
Date: Fri, 30 Oct 2026 00:51:16 +0000
Message-ID: <560238.c6512164384@nixpkgs.nixlore.dev>
In-Reply-To: <560238@nixpkgs.nixlore.dev>
References: <560238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560238#issuecomment-6512164384
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/31ecbaca1bdefa45dffc409f0250bd8039ea0010/pkgs/development/web/nodejs/nodejs.nix#L723-L728

No `nodejs` on powerpc64-linux, this gets pulled into `pipewire` and thus breaks abunch of stuff :(

#580756
