From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.mkDerivation: split out CMake/Meson flag handling
Date: Wed, 27 May 2026 18:28:07 +0000
Message-ID: <518539.c4557448927@nixpkgs.nixlore.dev>
In-Reply-To: <518539@nixpkgs.nixlore.dev>
References: <518539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518539#issuecomment-4557448927
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice to separate the setup hooks so we don't have to rebuild the tools themselves. Rebuilding the tools just for the setup hook IMO is a way for other unsavory stuff to leak in, and that can be a worse problem than the extra rebuild latency itself.

So seeing the discussion above --- I hope that follow-up work is also planned!

(Speaking with my longstanding fondness for cross things, not wearing my SC hat)
