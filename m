From: "redactedontop" <redactedontop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hyprland: XDG_CURRENT_DESKTOP set to start-hyprland when starting with UWSM
Date: Sat, 03 Jan 2026 18:54:54 +0000
Message-ID: <476375.c3707276953@nixpkgs.nixlore.dev>
In-Reply-To: <476375@nixpkgs.nixlore.dev>
References: <476375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476375#issuecomment-3707276953
X-GitHub-Login: redactedontop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In uwsm 0.26, it works. The warning shows but atleast now display portals and everything else work fine (because the fallback portal is still Hyprland and it's added to the env var). But, we need to add a `DesktopNames` field to the auto-generated UWSM entry (set to hyprland) in order to fully fix the bug. Was blocked on uwsm 0.26 but that's merged soo...
