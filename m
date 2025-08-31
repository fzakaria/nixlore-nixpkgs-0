From: "ein-shved" <ein-shved@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-music: workaround of release circle
Date: Sun, 31 Aug 2025 16:53:36 +0000
Message-ID: <438943.c3240271852@nixpkgs.nixlore.dev>
In-Reply-To: <438943@nixpkgs.nixlore.dev>
References: <438943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438943#issuecomment-3240271852
X-GitHub-Login: ein-shved
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> WDYM they move tags?

mmm... This is what means. Robot pushes commits to [wrapper project](https://github.com/cucumber-sp/yandex-music-linux) upon updating package by Yandex and adds tags. Then maintainer fixes wrapper code (in case of some bugs) and moves release tag to new commit. This procedure brakes nixpkgs package build when it uses tag as `rev`.
