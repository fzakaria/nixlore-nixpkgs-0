From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetube: fix wayland ozone flags
Date: Sun, 11 Jan 2026 03:44:58 +0000
Message-ID: <478906.c3733961239@nixpkgs.nixlore.dev>
In-Reply-To: <478906@nixpkgs.nixlore.dev>
References: <478906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478906#issuecomment-3733961239
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.electronjs.org/blog/electron-38-0#removed-electron_ozone_platform_hint-environment-variable

https://github.com/electron/electron/issues/41551

Looks like electron runs on native wayland by default now.

`grep -rl 'electron,' pkgs | xargs grep -r 'ozone-platform-hint=auto'`

We can still see a plenty of electron apps using this pattern though
