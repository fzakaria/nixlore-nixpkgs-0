From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bsh: add pname and version, also move to by-name
Date: Fri, 23 Jan 2026 09:53:16 +0000
Message-ID: <482980.c3789397174@nixpkgs.nixlore.dev>
In-Reply-To: <482980@nixpkgs.nixlore.dev>
References: <482980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482980#issuecomment-3789397174
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `b` in version lead me to think this should be bumped to 2.1.1,

We probably should, but I have no idea if such an update is compatible with `libreoffice`

> and we might want to set meta (is this possible on a fetchurl alone) ?

Yes, that's possible nowadays; it's also just using `lib.extendMkDerivation` so everything that you can do with `mkDerivation` can also be done with `fetchurl`
