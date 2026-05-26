From: "DaGenix" <DaGenix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] directx-shader-compiler: Fix on Darwin
Date: Tue, 26 May 2026 23:37:32 +0000
Message-ID: <524614.c4549930428@nixpkgs.nixlore.dev>
In-Reply-To: <524614@nixpkgs.nixlore.dev>
References: <524614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524614#issuecomment-4549930428
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### `x86_64-linux`

  :x: 4 packages failed to build:

- banjorecomp
- mariokart64recomp
- starfox64recomp
- zelda64recomp

  :white_check_mark: 8 packages built:

- directx-shader-compiler
- directx-shader-compiler.dev
- hyperspeedcube
- rbdoom-3-bfg
- rgp
- sdl3-shadercross
- sdl3-shadercross.dev
- sdl3-shadercross.lib

The failures are for recompiled N64 games and I believe each of them is failing since I didn't have a copy of the required ROM files.
