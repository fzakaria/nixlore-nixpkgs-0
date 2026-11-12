From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elmPackages: add tests for elm compiler and related tooling
Date: Thu, 12 Nov 2026 02:32:09 +0000
Message-ID: <586525.c6812651329@nixpkgs.nixlore.dev>
In-Reply-To: <586525@nixpkgs.nixlore.dev>
References: <586525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586525#issuecomment-6812651329
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI you can see what the 0.19.3 update looks like on top of this here: https://github.com/jerith666/nixpkgs/compare/elm-tests...elm-0.19.3 -- `nix-build -A pkgs.elmPackages.elm.tests` made it super easy to discover what works and what doesn't.

(Which makes me think, hrm, I guess I should mark some things `broken`, here and in the 0.19.3 update.)

Anyway, if we haven't come to consensus on this soon-ish, I'll probably disentangle the 0.19.3 update from this and get in up in its own PR.
