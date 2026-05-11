From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-hello: fix background image path in stylesheet
Date: Mon, 11 May 2026 19:33:07 +0000
Message-ID: <513685.c4424229038@nixpkgs.nixlore.dev>
In-Reply-To: <513685@nixpkgs.nixlore.dev>
References: <513685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513685#issuecomment-4424229038
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, but "fix build" doesn't accurately describe the situation. The package _builds_ fine on `master` (i.e., `nix-build -A nwg-hello` passes), only the background image isn't properly displayed. Something like `nwg-hello: fix background image path in stylesheet` would be more accurate.

> Careful! This is a recent fix: [nwg-piotr/nwg-hello#51](https://github.com/nwg-piotr/nwg-hello/pull/51)

I'm happy to review a PR bumping the version! (Could also be done in this PR.)
