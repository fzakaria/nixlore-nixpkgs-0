From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_search: init at 0.21.8
Date: Sun, 15 Feb 2026 20:50:04 +0000
Message-ID: <477892.c3905166501@nixpkgs.nixlore.dev>
In-Reply-To: <477892@nixpkgs.nixlore.dev>
References: <477892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477892#issuecomment-3905166501
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A `flake.nix` in the repository can help in some cases to use the package directly, outside of nixpkgs. It won't help with packaging this inside Nixpkgs, though.

Also, there is no big hurdle here - it seems like it's just a simple dependency (openssl) that is missing to be specified, according to the discussion above. It's just a matter of adding that.
