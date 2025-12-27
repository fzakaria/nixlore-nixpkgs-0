From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] footage: don't build on darwin
Date: Sat, 27 Dec 2025 19:57:03 +0000
Message-ID: <471127.c3694189515@nixpkgs.nixlore.dev>
In-Reply-To: <471127@nixpkgs.nixlore.dev>
References: <471127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471127#issuecomment-3694189515
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just saw this in the Nixpkgs manual:
> The difference between a package being unsupported on some system and being broken is admittedly a bit fuzzy. If a program ought to work on a certain platform, but doesn’t, the platform should be included in meta.platforms, but marked as broken with e.g. meta.broken = !hostPlatform.isWindows. Of course, this begs the question of what “ought” means exactly. That is left to the package maintainer.

I don't think I have a preference between using `meta.broken` or `meta.badPlatforms`.
