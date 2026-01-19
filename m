From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: move qmodule.pri to $dev too
Date: Mon, 19 Jan 2026 12:22:07 +0000
Message-ID: <481338.c3768069564@nixpkgs.nixlore.dev>
In-Reply-To: <481338@nixpkgs.nixlore.dev>
References: <481338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481338#issuecomment-3768069564
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well TBH I think the situation is more complex then I though - after skimming over:

- https://github.com/NixOS/nixpkgs/pull/447041
- https://github.com/NixOS/nixpkgs/pull/267311

So I think I will close this, as I also tried to build `pkgsCross.armv7l-hf-multiplatform.dsda-launcher` and it failed to build due to related errors...
