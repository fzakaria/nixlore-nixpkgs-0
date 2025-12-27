From: "zkourouma" <zkourouma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ivpn-service: Add v2ray support
Date: Sat, 27 Dec 2025 19:37:50 +0000
Message-ID: <474377.c3694179909@nixpkgs.nixlore.dev>
In-Reply-To: <474377@nixpkgs.nixlore.dev>
References: <474377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474377#issuecomment-3694179909
X-GitHub-Login: zkourouma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@blenderfreaky i was able to run the vpn successfully after stopping and running a local version of the ivpn-service. i'm still not 100% sure why the v2ray tags list is required, but it allowed the ivpn pkg to find the binary without looking in the top level store (i think)
