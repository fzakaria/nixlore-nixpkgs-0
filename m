From: "player131007" <player131007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/mihomo: Config file copied to global store?
Date: Mon, 13 Jul 2026 06:10:07 +0000
Message-ID: <541317.c4954943113@nixpkgs.nixlore.dev>
In-Reply-To: <541317@nixpkgs.nixlore.dev>
References: <541317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541317#issuecomment-4954943113
X-GitHub-Login: player131007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you're right, we should use `lib.types.externalPath`, which forbids real path types. That way, we can make sure interpolating `cfg.configFile` is safe.

cc @Guanran928
