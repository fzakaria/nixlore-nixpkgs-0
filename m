From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cosmic-greeter: add cosmic-randr to PATH; nixos/cosmic-greeter: install cosmic-comp by default
Date: Mon, 06 Oct 2025 17:15:57 +0000
Message-ID: <448844.c3372924977@nixpkgs.nixlore.dev>
In-Reply-To: <448844@nixpkgs.nixlore.dev>
References: <448844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448844#issuecomment-3372924977
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Oct 06 22:43:09 Ainz-NIX .cosmic-comp-wrapped[2608]: failed to read system shortcuts config 'system_actions': GetKey("system_actions", Os { code: 2, kind: NotFound, message: "No such file or directory" })
Oct 06 22:43:09 Ainz-NIX .cosmic-comp-wrapped[2608]: failed to read local shortcuts config 'system_actions': GetKey("system_actions", Os { code: 2, kind: NotFound, message: "No such file or directory" })
Oct 06 22:43:09 Ainz-NIX .cosmic-comp-wrapped[2608]: shortcuts custom config error: GetKey("custom", Os { code: 2, kind: NotFound, message: "No such file or directory" })
Oct 06 22:43:09 Ainz-NIX .cosmic-comp-wrapped[2608]: Unable to become drm master, assuming unprivileged mode
Oct 06 22:43:09 Ainz-NIX .cosmic-comp-wrapped[2608]: Unable to become drm master, assuming unprivileged mode
Oct 06 22:43:09 Ainz-NIX .cosmic-comp-wrapped[2608]: Unable to load xcursor, using fallback cursor
Oct 06 22:43:09 Ainz-NIX .cosmic-comp-wrapped[2608]: Unable to load xcursor, using fallback cursor
Oct 06 22:43:09 Ainz-NIX .cosmic-comp-wrapped[2608]: Error running kiosk child.
Oct 06 22:43:09 Ainz-NIX .cosmic-comp-wrapped[2608]: Unable to load xcursor, using fallback cursor
Oct 06 22:43:35 Ainz-NIX .cosmic-comp-wrapped[2608]: Failed to set xwayland primary output: The provided output wasn't known to Xwayland
```

Still the same gray screen I am afraid.

I wonder what is causing "no such file and directory". Could you post output of your system `journalctl |grep cosmic` so we can compare?
