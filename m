From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webfontkitgenerator: 1.2.0 -> 1.3.0
Date: Sun, 27 Jul 2025 09:18:15 +0000
Message-ID: <428595.c3124255256@nixpkgs.nixlore.dev>
In-Reply-To: <428595@nixpkgs.nixlore.dev>
References: <428595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428595#issuecomment-3124255256
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The app changed name to "Webfont Bundler". Should I move and rename the package to "webfont-bundler"?

I think that's a good idea, just make sure to add an alias for the old package name to alias.nix and a release note entry to the nixpkgs 25.11 release notes.
