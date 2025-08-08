From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: let networkd handle privacy extensions
Date: Fri, 08 Aug 2025 22:13:40 +0000
Message-ID: <431967.c3169426141@nixpkgs.nixlore.dev>
In-Reply-To: <431967@nixpkgs.nixlore.dev>
References: <431967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431967#issuecomment-3169426141
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moved it into the networkd module.

> (You can use networkd without networking.useNetworkd, and this default would still apply there, so it probably doesn’t belong in this file.)

Right now, this is *always* enabled so this change doesn't change the default NixOS behaviour. The only difference is that if you enable networkd, you now use native networkd features to set these flags.
