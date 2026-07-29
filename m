From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontconfig: add `doc` & `man` outputs
Date: Wed, 29 Jul 2026 18:35:31 +0000
Message-ID: <530122.c5122012651@nixpkgs.nixlore.dev>
In-Reply-To: <530122@nixpkgs.nixlore.dev>
References: <530122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530122#issuecomment-5122012651
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO it's probably best to still keep the `installCheckPhase` for now, following the discussion below.

https://github.com/NixOS/nixpkgs/blob/579fa02c47371f348efda0af20b62be9e76bed7a/pkgs/development/libraries/fontconfig/default.nix#L29-L30
