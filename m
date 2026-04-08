From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos: allow core modules to be evaluated more independently.
Date: Wed, 08 Apr 2026 15:10:34 +0000
Message-ID: <507676.c4207301318@nixpkgs.nixlore.dev>
In-Reply-To: <507676@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676#issuecomment-4207301318
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So to be clear, I want this to succeed, but to make it succeed we have to respect the project, it's quality and its production use cases.

Does this not respect the project and its quality from your point of view? I am cautiously positive that it won't impact it's production use cases. At least for the closures I tested, it was a noop if you had all modules loaded - which, as you know, must be true for all current supported nixos closures. Happy to check this again.
