From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libserial: init at 1.0.0-unstable-2025-09-02
Date: Sun, 22 Nov 2026 09:27:59 +0000
Message-ID: <570031.rc4657522086@nixpkgs.nixlore.dev>
In-Reply-To: <570031.patch.07018df306cd@nixpkgs.nixlore.dev>
References: <570031@nixpkgs.nixlore.dev> <570031.patch.07018df306cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570031#discussion_r4657522086
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libserial/package.nix b/pkgs/by-name/li/libserial/package.nix

That's a classic issue with Nixpkgs. That's a genuinly upstream bug, I've had a few interactions with upstream developers about this:

- https://github.com/IgKh/katvan/issues/46
- https://github.com/libressl/portable/pull/1206
- https://cmake.org/cmake/help/latest/module/GNUInstallDirs.html#result-variables

The correct thing is to send upstream a patch. Should be super easy with an LLM if you are clueless with CMake.
