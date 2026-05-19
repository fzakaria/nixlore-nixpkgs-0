From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: Migrate SDL libs to their real names, no capitals, no underscores
Date: Tue, 19 May 2026 17:15:08 +0000
Message-ID: <522007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522007
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While doing some dev with SDL libs, I found it pretty annoying that the discoverability was pretty low.

1. Not all of the libraries have their real names (sdl12-compat is named SDL_compat for some reason?)
2. Many of them use capitals for `SDL`, which is not good practice in nixpkgs
3. Many of them use underscores, which is also not good practice in nixpkgs

So it would be nice to migrate them to new names that fix those issues. 

Also remove the aliases that are in `top-level/all-packages` and move them to the aliases file (SDL and SDL2)

## Tracking

- [x] SDL_compat #522006
- [ ] SDL2
- [ ] SDL_gfx
- [ ] SDL_net
- [ ] SDL_ttf
- [ ] SDL2_gfx
- [ ] SDL2_net
- [ ] SDL2_ttf
- [ ] SDL_image
- [ ] SDL_mixer
- [ ] SDL_sixel
- [ ] SDL_sound
- [ ] SDL2_Pango
- [ ] SDL2_image
- [ ] SDL2_mixer
- [ ] SDL2_sound
- [ ] SDL_stretch
- [ ] SDL_audiolib
- [ ] SDL alias to `top-level/aliases.nix`
- [ ] SDL2 alias to `top-level/aliases.nix`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/522007
