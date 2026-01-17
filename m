From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stuntrally: 2.7 -> 3.3, modernize, and move to by name; ogre-next: init at 3.0.0
Date: Sat, 17 Jan 2026 08:16:05 +0000
Message-ID: <445054.c3762890464@nixpkgs.nixlore.dev>
In-Reply-To: <445054@nixpkgs.nixlore.dev>
References: <445054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445054#issuecomment-3762890464
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

crash on wayland kde plasma
```
An exception has occured: OGRE EXCEPTION(9:UnimplementedException): Unexpected WM! (SDL2) in GraphicsSystem::initialize at /build/source/src/OgreCommon/GraphicsSystem.cpp (line 348)

```

need wrapProgram --set SDL_VIDEODRIVER x11
