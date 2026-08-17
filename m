From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Parabolic: program provided name clearly incorrect
Date: Mon, 17 Aug 2026 18:00:21 +0000
Message-ID: <550019.c5318410293@nixpkgs.nixlore.dev>
In-Reply-To: <550019@nixpkgs.nixlore.dev>
References: <550019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550019#issuecomment-5318410293
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope. `mainProgram` is the .... name of the program.
The `#parabolic` is the name of the attribute (i.e. there is a `parabolic` attribute within the nixpkgs instance).

These can be independent, though the former defaults to the latter when not explicitly set.
(Here it's explicitly set, so.)
