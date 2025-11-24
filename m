From: "neirenoir" <neirenoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hyprlandPlugins.hy3: Will not load on unstable because it has not been built against 0.52.x of Hyprland
Date: Mon, 24 Nov 2025 19:31:48 +0000
Message-ID: <461697.c3572401734@nixpkgs.nixlore.dev>
In-Reply-To: <461697@nixpkgs.nixlore.dev>
References: <461697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461697#issuecomment-3572401734
X-GitHub-Login: neirenoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should have been fixed by https://github.com/NixOS/nixpkgs/commit/44b65604a80f0cf3f4479e5aca7764f235fa59c4, but now Hyrpland won't boot at all on my machine!

```
Nov 24 20:23:43 kopika uwsm_Hyprland[2497]: Hyprland has crashed :( Consult the crash report at /home/neirenoir/.cache/hyprland/hyprlandCrashReport2497.txt for more information.
Nov 24 20:23:43 kopika uwsm_Hyprland[2497]:   what():  basic_string::substr: __pos (which is 7) > this->size() (which is 6)
Nov 24 20:23:43 kopika uwsm_Hyprland[2497]: terminate called after throwing an instance of 'std::out_of_range'
```

This sounds upstream, doesn't it?

EDIT: it's upstream https://github.com/hyprwm/Hyprland/discussions/12319
