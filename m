From: "xoconoch" <xoconoch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscadPackages.dotscad: init at 3.3
Date: Wed, 26 Aug 2026 16:04:08 +0000
Message-ID: <555769.c5427792326@nixpkgs.nixlore.dev>
In-Reply-To: <555769@nixpkgs.nixlore.dev>
References: <555769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555769#issuecomment-5427792326
X-GitHub-Login: xoconoch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized it was not necessary to modify `buildOpenSCADPackage`. Simply making `libName` an overridable argument for `openscadPackages.dotscad` sufficed. Now, the user may override `openscadPackages.dotscad.libName = ""` in order to put the library's files in the root of `OPENSCADPATH`. Should we tell the user through an evaluation warning about this? On top of the wiki page, obviously.
