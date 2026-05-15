From: "lopter" <lopter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: fix build on Darwin
Date: Fri, 15 May 2026 18:49:55 +0000
Message-ID: <515997.c4462440861@nixpkgs.nixlore.dev>
In-Reply-To: <515997@nixpkgs.nixlore.dev>
References: <515997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515997#issuecomment-4462440861
X-GitHub-Login: lopter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I was able to reproduce @karlbeecken, build failure, Claude came up with the attached patch which extends [`8f93f2d`](https://github.com/qt/qtwebengine/commit/8f93f2d8245e07697d88bd5b9831c55c7537826e), I feel like this one looks meh, I can try to take a look this weekend, and I am gonna reach out to upstream Monday morning CEST, as this is growing in scope.

edit: rebase & included new patch see: https://github.com/lopter/nixpkgs/blob/lo-qtwebengine/pkgs/development/libraries/qt-6/modules/qtwebengine/lflags-remove-strip-darwin-isysroot.patch.
