From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jagex-launcher: init at 0.1.8
Date: Fri, 21 Aug 2026 14:59:02 +0000
Message-ID: <547255.c5371569167@nixpkgs.nixlore.dev>
In-Reply-To: <547255@nixpkgs.nixlore.dev>
References: <547255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547255#issuecomment-5371569167
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Orbsa I gave it a quick test earlier, but RuneLite failed to launch. Is it trying to download its own AppImage at runtime?
(`~/.local/share/Jagex Launcher/games/runelite/RuneLite.AppImage`)

Also, we probably need to disable the launcher's self-updater, otherwise logins will break as soon as an upstream update is released.

(0.1.6 is latest available)
