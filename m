From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] podman-desktop: patch for deadlock on darwin
Date: Sun, 31 May 2026 15:55:15 +0000
Message-ID: <526224.c4587219004@nixpkgs.nixlore.dev>
In-Reply-To: <526224@nixpkgs.nixlore.dev>
References: <526224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526224#issuecomment-4587219004
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Few things.

1. If there's a nixpkgs issue in the package, you should report an issue with reproduction steps. The app does not crash / deadlock for me, so if you have additional steps to trigger it, please capture in the bug report and we can proceed there.
2. We may want to know if this same bug is reproducible with upstream app builds. If so, the issue should (also) be reported for upstream. Include details there too.
3. On first sight, disabling functionality for the platform is a no-go neither for nixpkgs nor for upstream. But maybe I'm missing something and upstream would feel different.

As a side note, with the latest app version on the latest MacOS, I don't even see any tray icons in my menu bar. I couldn't find a setting in the UI to enable it, so not sure if my app doesn't crash / deadlock because this feature is not enabled somehow. If you have ideas why the app wouldn't show any tray icons, please let me know.
