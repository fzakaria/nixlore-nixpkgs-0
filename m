From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql.pg_config: sysconfdir not pointing at NixOS configuration's postgresql.conf
Date: Tue, 02 Sep 2025 18:48:35 +0000
Message-ID: <436992.c3246431802@nixpkgs.nixlore.dev>
In-Reply-To: <436992@nixpkgs.nixlore.dev>
References: <436992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436992#issuecomment-3246431802
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should be pointing at the `/nix` dir where `postgresql.conf` is kept.

Could you elaborate why?

Putting the config file into `postgresql`'s store path would mean you'd have to recompile postgresql on every configuration change. That's not desirable, right?
