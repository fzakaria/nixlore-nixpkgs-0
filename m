From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steel{,-language-server}: stop setting default `STEEL_HOME`
Date: Wed, 08 Jul 2026 15:12:19 +0000
Message-ID: <539326.c4916279698@nixpkgs.nixlore.dev>
In-Reply-To: <539326@nixpkgs.nixlore.dev>
References: <539326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539326#issuecomment-4916279698
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What would the in-store dir contain? Currently there is no Helix plugins or Steel packages packaged inside Nixpkgs.

Furthermore, user also may install the plugins using the Steel CLI as it is the method that is most advertised. And users following those methods would encounter this error (eg: mattwparas/steel#670). Imo this would make it a bad experience ootb for new users. And since these default wont work anyway as stated above, it's just better to relax this default for the time being until we figure out how to deal with it later.
