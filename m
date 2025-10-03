From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2025-09-21
Date: Fri, 03 Oct 2025 09:31:52 +0000
Message-ID: <444862.c3364962204@nixpkgs.nixlore.dev>
In-Reply-To: <444862@nixpkgs.nixlore.dev>
References: <444862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444862#issuecomment-3364962204
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `qt5.qtdeclarative` broke on x86_64-darwin
  https://hydra.nixos.org/build/308119015/nixlog/3/tail
  probably triggered by clang: 19 -> 21
  This would block the `nixpkgs-unstable` channel via `qt5.qtmultimedia`.
  maintainers: @qknight @ttuegel @periklis @bkchr
  
- [x] `python3Packages.cherrypy` broke on x86_64-darwin
  https://hydra.nixos.org/build/308085146/nixlog/2/tail
  This would block the `nixpkgs-unstable` channel via inkscape (though this blocker membership might be disputable/changed).
  No maintainers.  /cc inkscape maintainers: @jtojnar @x123 @Luflosi
  EDIT: after several attempts we did get a success, so I'm ticking it, but...
