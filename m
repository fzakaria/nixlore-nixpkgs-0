From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wayqt (indirect qtgreet)
Date: Mon, 03 Nov 2025 10:55:36 +0000
Message-ID: <455827.c3479937505@nixpkgs.nixlore.dev>
In-Reply-To: <455827@nixpkgs.nixlore.dev>
References: <455827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455827#issuecomment-3479937505
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The failure is due to wayqt not building with Qt 6.10. Upstream has fixed this in the following commit: [gitlab.com/desktop-frameworks/wayqt/-/commit/ffa8207b1cc07abc23957b17ba965e0bd76e7d98](https://gitlab.com/desktop-frameworks/wayqt/-/commit/ffa8207b1cc07abc23957b17ba965e0bd76e7d98)

I tested this patch and it still won’t compile, see https://gitlab.com/desktop-frameworks/wayqt/-/issues/6
```
       > ../lockIntegration/SessionLockImpl.cpp:83:10: error: 'class SessionLockSurfaceImpl' has no member named 'handleExpose'
       >    83 |     sls->handleExpose( QRect( QPoint(), QSize( (int)width, (int)height ) ) );
       >       |          ^~~~~~~~~~~~

```
