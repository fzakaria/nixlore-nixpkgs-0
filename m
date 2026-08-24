From: "xoconoch" <xoconoch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscadPackages.dotscad: init at 3.3
Date: Mon, 24 Aug 2026 14:24:40 +0000
Message-ID: <555769.c5396608231@nixpkgs.nixlore.dev>
In-Reply-To: <555769@nixpkgs.nixlore.dev>
References: <555769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555769#issuecomment-5396608231
X-GitHub-Login: xoconoch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if an overridable parameter is worth the effort.

I was thinking modifying `buildOpenSCADPackage` to make `libName` overridable. This way, the user may decide which libraries they want on the root of their `OPENSCADPATH` by overriding `libName` to an empty string.

> Do you know of any OpenSCAD libraries with dependencies, by the way?

The only one I could find was https://github.com/pinkfish/openscad_boardgame_toolkit, which depends on BOSL2. Shouldn't be complicated to achieve this.
