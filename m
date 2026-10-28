From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron: add libva and libkrb5 to the runtime path
Date: Wed, 28 Oct 2026 18:48:48 +0000
Message-ID: <569737.c6477678054@nixpkgs.nixlore.dev>
In-Reply-To: <569737@nixpkgs.nixlore.dev>
References: <569737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569737#issuecomment-6477678054
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you test if using `electron_*-bin` is also failing? If yes please also edit the library path in
`pkgs/development/tools/electron/binary/generic.nix`
