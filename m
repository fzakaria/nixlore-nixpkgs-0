From: "nix-julia" <nix-julia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xray: 26.9.9 -> 26.10.31
Date: Thu, 05 Nov 2026 20:06:18 +0000
Message-ID: <576986.c6668042881@nixpkgs.nixlore.dev>
In-Reply-To: <576986@nixpkgs.nixlore.dev>
References: <576986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576986#issuecomment-6668042881
X-GitHub-Login: nix-julia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made a PR for the directory path issue. Regarding the geoip entries, I'm going to keep the Nix packaging aligned with the upstream project's design as mentioned above.
I did consider adding the full-geoip.dat file, but there are two main obstacles: first, the file size is quite large and would put too much pressure on the global nixpkgs cache. Second, the releases in the xray-rules-dat repository are only kept for 7 days, making them unsuitable for a stable Nix derivation.
