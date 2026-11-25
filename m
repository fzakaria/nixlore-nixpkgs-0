From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ant: build from source
Date: Wed, 25 Nov 2026 20:16:48 +0000
Message-ID: <592514.c7173434819@nixpkgs.nixlore.dev>
In-Reply-To: <592514@nixpkgs.nixlore.dev>
References: <592514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592514#issuecomment-7173434819
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not familiar with ant, but it seems like these failures are related to this change (ant + jdk8 on Linux):

domination https://hydra.nixos.org/build/355486188/log
jpsxdec https://hydra.nixos.org/build/355486827/log
javacc https://hydra.nixos.org/build/355486782/log
freemind https://hydra.nixos.org/build/355486369/log
freetts https://hydra.nixos.org/build/355486373/log
jasmin https://hydra.nixos.org/build/355486762/log
java-cup https://hydra.nixos.org/build/355486764/log
jdepend https://hydra.nixos.org/build/355486788/log
brmodelo https://hydra.nixos.org/build/355485846/log
ili2c https://hydra.nixos.org/build/355486710/log

These are the ones I could quickly find on x86_64-linux; aarch64-linux fails the same way when built (darwin is fine).
