From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixVersions.stable: nix_2_28 -> nix_2_31
Date: Sun, 07 Sep 2025 15:17:25 +0000
Message-ID: <440681.c3263844999@nixpkgs.nixlore.dev>
In-Reply-To: <440681@nixpkgs.nixlore.dev>
References: <440681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440681#issuecomment-3263844999
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There might be some things to iron out in patch releases. @Mic92, what are the plans for Darwin build-dir length changes? That should be ported over to 2.31 if it's going to become the new stable. There are also other relevant changes that we should pick from @emilazy's stack for Lix to mitigate the socket path length limitations.
