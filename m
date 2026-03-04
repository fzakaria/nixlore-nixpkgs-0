From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scrcpy: 7-year-old SDL_RENDERER_SOFTWARE fallback patch causes invisible window on Wayland (niri)
Date: Wed, 04 Mar 2026 23:07:15 +0000
Message-ID: <496530.c4000868982@nixpkgs.nixlore.dev>
In-Reply-To: <496530@nixpkgs.nixlore.dev>
References: <496530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496530#issuecomment-4000868982
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can reproduce the problem of invisible window on Wayland. By the way, on X11, the window frame is visible, but the window content is still invisible. I can confirm that removing `postPatch` fixes the problem on X11.

By the way, please verify the information provided by LLM. There is no `--video-renderer` option.
