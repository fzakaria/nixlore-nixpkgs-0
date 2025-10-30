From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regression: infinite recursion when passing a function to nixpkgs' config arg
Date: Thu, 30 Oct 2025 14:36:42 +0000
Message-ID: <456994.c3468347811@nixpkgs.nixlore.dev>
In-Reply-To: <456994@nixpkgs.nixlore.dev>
References: <456994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456994#issuecomment-3468347811
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly I'm being unfair in asserting that this was the intent of making `config` a function, or at least in the implication that this usage is entirely broken. In particular, `pkgs.lib.getName` seems to still work just fine in the definition of `allowUnfreePredicate`.  It's just my use case with referencing a license from `pkgs.lib.licenses` in `allowlistedLicenses` that's not working.
