From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: respect separateDebugInfo setting
Date: Tue, 09 Sep 2025 02:08:41 +0000
Message-ID: <433122.c3268605620@nixpkgs.nixlore.dev>
In-Reply-To: <433122@nixpkgs.nixlore.dev>
References: <433122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433122#issuecomment-3268605620
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ShamrockLee are you in the Nixpkgs stdenv matrix channel? Following a conversation I had with @infinisil at NixCon, I’d like to pose the question of “what would moving setup hooks into the nix expression language look like” to you and the stdenv folks. As an example, one could imagine setup hooks as acting on the derivation attributes (setup hooks as functions which could be provided to overrates, as an example, adding phases or setting environment variables) rather than the somewhat spooky sourcing of bash scripts we have currently.
I thought Matrix could be a good place for that to happen.
