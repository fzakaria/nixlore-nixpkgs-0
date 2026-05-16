From: "Superredstone" <Superredstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotiflac: init at 7.1.6
Date: Sat, 16 May 2026 08:43:39 +0000
Message-ID: <486412.c4466366352@nixpkgs.nixlore.dev>
In-Reply-To: <486412@nixpkgs.nixlore.dev>
References: <486412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486412#issuecomment-4466366352
X-GitHub-Login: Superredstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if that helps, but when I ran the AppImage version using the river window manager (no DE), I manually added the webkitgtk_4_1 lib for SpotiFLAC to work:
> 
> ```
> LD_LIBRARY_PATH=/nix/store/mah3qz9bsr5d0ach1xmkbfbnd2dsrkvp-webkitgtk-2.52.1+abi=4.1/lib/ appimage-run SpotiFLAC-amd64.AppImage
> ```

The issue should already be fixed with the latest commit, let me know if I'm wrong.
