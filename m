From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gimp: 2.10.38 -> 3.0.4
Date: Fri, 03 Oct 2025 19:16:48 +0000
Message-ID: <448263.c3366915786@nixpkgs.nixlore.dev>
In-Reply-To: <448263@nixpkgs.nixlore.dev>
References: <448263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448263#issuecomment-3366915786
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Toppler fails to build with
```
( cd _build && gimp -i -b "(let* ((image (car(gimp-xcf-load 1 \"../datafile/scroller.xcf\" \"ttt\")))(layers (cadr(gimp-image-get-layers image))))(file-png-save-defaults 1 image (aref layers 0) \"scr1_colors_rgb.png\" \"ttt\")(gimp-quit 1))" )

(gimp:456): Gtk-WARNING **: 19:09:02.266: cannot open display: 
make: *** [Makefile:167: _build/scroller.dat] Error 1
```
cc @fgaz
