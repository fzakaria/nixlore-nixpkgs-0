From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] love: fix segfault on Darwin by using CMake build
Date: Sun, 28 Dec 2025 12:08:06 +0000
Message-ID: <473153.c3694697600@nixpkgs.nixlore.dev>
In-Reply-To: <473153@nixpkgs.nixlore.dev>
References: <473153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473153#issuecomment-3694697600
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current package installs the following into share: 
```
share/applications/love.desktop
share/icons/hicolor/scalable/mimetypes/application-x-love-game.svg
share/man/man1/love.1.gz
share/mime/packages/love.xml
share/pixmaps/love.svg
```

Do you know if those are still getting built with CMake?
