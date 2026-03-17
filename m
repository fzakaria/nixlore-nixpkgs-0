From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libnest2d, python3Packages.libsavitar: fix build with cmake4; python3Packages.libarcus, python3Packages.pynest2d: fix build
Date: Tue, 17 Mar 2026 14:26:26 +0000
Message-ID: <458513.c4075386055@nixpkgs.nixlore.dev>
In-Reply-To: <458513@nixpkgs.nixlore.dev>
References: <458513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458513#issuecomment-4075386055
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I see `.libarcus` [breaking again](https://hydra.nixos.org/build/321860940/nixlog/4/tail), maybe it should get updated instead?  (though the fix would be probably easy)  We seem to be on a really old tag: https://github.com/Ultimaker/libArcus/tags  and it all feels like perhaps noone is using it in nixpkgs anyway.
