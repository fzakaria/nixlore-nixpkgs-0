From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsoup_3: run tests by default on linux
Date: Sat, 21 Nov 2026 05:55:15 +0000
Message-ID: <584564.c7058262726@nixpkgs.nixlore.dev>
In-Reply-To: <584564@nixpkgs.nixlore.dev>
References: <584564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584564#issuecomment-7058262726
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One test keeps failing on `pkgsi686Linux.libsoup_3` builds repeatedly:
https://hydra.nixos.org/build/354380346/step/1/log/tail
so I guess, we simply skip also this test on that platform?  Or all of them for lack of wanting to debug it in future as well?
