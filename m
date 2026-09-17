From: "nyakase" <nyakase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strawberry: 1.2.21 -> 1.2.31
Date: Thu, 17 Sep 2026 21:32:21 +0000
Message-ID: <560021.c5721527625@nixpkgs.nixlore.dev>
In-Reply-To: <560021@nixpkgs.nixlore.dev>
References: <560021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560021#issuecomment-5721527625
X-GitHub-Login: nyakase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would suck a bit to lose the out-of-the-box support. From the [post you linked](https://forum.strawberrymusicplayer.org/topic/6076/when-building-from-source-use-the-official-strawberry-tar-xz-not-the-auto-generated-tar-gz-or-zip/3) it seems the developer's main concerns were forks:

> This makes it more unlikely that other projects that fork of strawberry continue to use the same API credentials.

I suppose this makes sense, one doesn't want forks to identify themselves as "Strawberry Music Player". But until stated otherwise I think it should be okay to vendor the credentials since this is Strawberry. Arch Linux is [just copying the file](https://gitlab.archlinux.org/archlinux/packaging/packages/strawberry/-/commit/b47db528cf8d339e85575596bf89110e03162c97).

If they do get vendored it would be a good idea to have an updateScript for them.
