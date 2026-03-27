From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: python3Packages.contourpy
Date: Fri, 27 Mar 2026 14:24:37 +0000
Message-ID: <482107.c4142989646@nixpkgs.nixlore.dev>
In-Reply-To: <482107@nixpkgs.nixlore.dev>
References: <482107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482107#issuecomment-4142989646
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Explicitly setting the `build-dir` meson-python build config setting should fix this:

- https://github.com/NixOS/nixpkgs/pull/504111
- https://github.com/mesonbuild/meson-python/issues/671
- https://github.com/mesonbuild/meson-python/issues/703
