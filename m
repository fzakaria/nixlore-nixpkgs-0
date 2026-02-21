From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: fix runtime dependencies
Date: Sat, 21 Feb 2026 11:24:49 +0000
Message-ID: <492624.c3938634782@nixpkgs.nixlore.dev>
In-Reply-To: <492624@nixpkgs.nixlore.dev>
References: <492624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492624#issuecomment-3938634782
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I grepped `xdg-settings` through signal-desktop source and its node_modules but nothing interesting came up.

Web searching `LaunchProcess: failed to execvp` has several hits for other electron apps so perhaps it's electron/chromium that actually needs to have `xdg-utils` in its path.
