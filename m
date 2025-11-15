From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] treewide: remove obsolete instances of darwinMinVersionHook
Date: Sat, 15 Nov 2025 21:50:37 +0000
Message-ID: <462019.c3536941269@nixpkgs.nixlore.dev>
In-Reply-To: <462019@nixpkgs.nixlore.dev>
References: <462019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462019#issuecomment-3536941269
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that I have left qt6 untouched in this PR as it causes a much larger rebuild, so that will have to be done in a separate staging PR.

https://github.com/NixOS/nixpkgs/blob/9c6fce2be676d6ac14de9fba424eb7acb31a46e3/pkgs/development/libraries/qt-6/default.nix#L41
