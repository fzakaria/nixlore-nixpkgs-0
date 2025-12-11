From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/postgresql: postgresql-setup never finishes if database is setup as a standby
Date: Thu, 11 Dec 2025 10:27:28 +0000
Message-ID: <469859.c3641262670@nixpkgs.nixlore.dev>
In-Reply-To: <469859@nixpkgs.nixlore.dev>
References: <469859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469859#issuecomment-3641262670
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also note that we still need to make the `postgresql.target` work - so the postgresql-setup service should also not be added here in that case:

https://github.com/NixOS/nixpkgs/blob/7c53f0670b1c26c6a5bc0e31b55dcfacdd2370bc/nixos/modules/services/databases/postgresql.nix#L767-L774
