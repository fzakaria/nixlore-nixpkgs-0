From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amnezia-vpn: cant connect to amneziawg protocol
Date: Thu, 18 Sep 2025 21:23:05 +0000
Message-ID: <444094.c3309767987@nixpkgs.nixlore.dev>
In-Reply-To: <444094@nixpkgs.nixlore.dev>
References: <444094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444094#issuecomment-3309767987
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch!
As a temporary solution you can create an overlay to override `amneziawg-go` package version.
I'll add an override for `amneziawg-go` to match vendored version for the `amnezia-vpn` package soon.
