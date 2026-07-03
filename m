From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Delete duplicated code and make mkCoqDerivation a wrapper on top of mkRocqDerivation
Date: Fri, 03 Jul 2026 08:44:04 +0000
Message-ID: <537856.c4874419113@nixpkgs.nixlore.dev>
In-Reply-To: <537856@nixpkgs.nixlore.dev>
References: <537856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537856#issuecomment-4874419113
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am surprised that this has changed the derivations and required rebuilding, but at least it doesn't seem to break anything (would have to be double-checked with the Coq Nix Toolbox CI).
