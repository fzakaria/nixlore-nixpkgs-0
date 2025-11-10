From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.gpy: remove at 1.13.2
Date: Mon, 10 Nov 2025 23:15:54 +0000
Message-ID: <457904.c3514297777@nixpkgs.nixlore.dev>
In-Reply-To: <457904@nixpkgs.nixlore.dev>
References: <457904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457904#issuecomment-3514297777
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There seems to be no movement in upstream in the last months regarding this. Maybe we should rather drop the package.

Makes sense, I've dropped this package and its one depending package, `gpy` (these days `gpytorch` can likely be used instead, albeit not with the same API, but probably `gpy` had few to no Nix users anyway).
