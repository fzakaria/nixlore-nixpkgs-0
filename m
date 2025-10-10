From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] swiftPackages.*: 5.8 -> 5.10.1
Date: Fri, 10 Oct 2025 02:55:58 +0000
Message-ID: <447292.c3388102112@nixpkgs.nixlore.dev>
In-Reply-To: <447292@nixpkgs.nixlore.dev>
References: <447292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447292#issuecomment-3388102112
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this version of Swift explicitly does not support macros (despite them being introduced in Swift 5.9) because macro support in the compiler requires swift-syntax, which can only be built when building Swift with a host Swift toolchain.

In general this update is a stopgap solution until @reckenrode's upcoming/in-progress rewrite of the derivation, so my goal has been "no more broken than before". Especially given that #447364 has just been merged, I'd like to get this in so that Swift and its dependents can continue to build.
