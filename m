From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.packagesFromDirectory`: restore `recurseIntoDirectory` argument
Date: Wed, 27 Aug 2025 18:23:52 +0000
Message-ID: <437251.c3229268473@nixpkgs.nixlore.dev>
In-Reply-To: <437251@nixpkgs.nixlore.dev>
References: <437251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437251#issuecomment-3229268473
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> perhaps that sort of behaviour should be implemented as a `default.nix` or something that overrides the behaviour per-directory to put the behaviour more local to the relevant code

@lf- is correct here, I'm hoping to work on another change to make it possible to specify whether or not a new scope is created in the relevant directory.
