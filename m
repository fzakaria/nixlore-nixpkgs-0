From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: Fix incorrect shebang at build time
Date: Mon, 12 Jan 2026 22:13:24 +0000
Message-ID: <479469.c3740760429@nixpkgs.nixlore.dev>
In-Reply-To: <479469@nixpkgs.nixlore.dev>
References: <479469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479469#issuecomment-3740760429
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How are you getting these results? Are you cross-compiling? It built fine for me on native x86_64-linux.

I was not cross compiling. Not sure why it failed for me or working at the build servers. Looking at the [upstream code](https://github.com/qt/qtwebengine/blob/9735440fea1b7da8373ddbf8955d76739a1e8a3c/cmake/QtConfigureHelpers.cmake#L220), you can see that this problematic script is generated there.
