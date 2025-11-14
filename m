From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidraw: 1.4.1 -> 1.4.4
Date: Fri, 14 Nov 2025 19:49:07 +0000
Message-ID: <461315.c3534327574@nixpkgs.nixlore.dev>
In-Reply-To: <461315@nixpkgs.nixlore.dev>
References: <461315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461315#issuecomment-3534327574
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well that's a fun one...

It seems to be a case of #39308, happening in the `rawler` submodule. That's a fork of `dnglab`, which is also packaged here. So I'm trying the same fix as is applied there (see: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/dn/dnglab/package.nix#L15-L17).

Running `nixpkgs-review` now on all build targets ([logs](https://github.com/PhiliPdB/nixpkgs-review-gha/actions/runs/19375867265)).
