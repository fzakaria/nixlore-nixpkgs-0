From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] podman-desktop: 1.22.1 -> 1.23.1, update fetcherVersion
Date: Tue, 25 Nov 2025 23:59:54 +0000
Message-ID: <463074.c3578117223@nixpkgs.nixlore.dev>
In-Reply-To: <463074@nixpkgs.nixlore.dev>
References: <463074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463074#issuecomment-3578117223
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for digging out the electron wayland issue!

---

I tried it on my Linux desktop (barebones hyprland) and yes - the app correctly opens the window but the DPI looked crappy. See screenshot. (Note blurred fonts.)

https://github.com/user-attachments/assets/275233ec-0e39-40dc-b744-a573aa3b0caf

Maybe I'm not configuring x11 emulation properly, not sure. But I didn't have this issue with the Wayland backend. Any ideas?

---

I see https://github.com/electron/electron/pull/48600 was merged and is supposed to be the fix for the original issue that required the x11 hack. But it was included in electron-39-x-y branch, so I wonder what's going on here... And here someone was complaining that while a fix in Electron fixed crashes, the window not showing up is still an issue: https://github.com/podman-desktop/podman-desktop/issues/14123#issuecomment-3375317116
