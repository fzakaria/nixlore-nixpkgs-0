From: "toimine" <toimine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: many apps fail on a new Wine prefix as it can no longer initialise OpenGL
Date: Sun, 25 Oct 2026 16:17:07 +0000
Message-ID: <578819.c6400047476@nixpkgs.nixlore.dev>
In-Reply-To: <578819@nixpkgs.nixlore.dev>
References: <578819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578819#issuecomment-6400047476
X-GitHub-Login: toimine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve done some more checking
OpenRCT2 crashes in OpenGL rendering mode with
```
openrct2 $ terminate called after throwing an instance of 'OpenRCT2::Ui::SDLException'
what():  SDL_CreateWindow(OpenRCT2, 217, 142, 1485, 788, 8226) failed: Couldn't find matching GLX visual: Couldn't find matching GLX visual
```
but neither https://github.com/NixOS/nixpkgs/issues/557626 nor https://github.com/NixOS/nixpkgs/issues/558288 caused a crash for me
