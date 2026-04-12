From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.legacy_580: add missing 580 top-level entry
Date: Sun, 12 Apr 2026 10:24:51 +0000
Message-ID: <505263.c4231296658@nixpkgs.nixlore.dev>
In-Reply-To: <505263@nixpkgs.nixlore.dev>
References: <505263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505263#issuecomment-4231296658
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally I believe we need to deprecate these aliases in favor of using `linuxPackages.nvidiaPackages.*` directly, since they are kind of inconsistent. (And the `_open` aliases might be broken since they don't have the same passthru attributes as the non-open driver.)

In general there probably need to be a discussion about what drivers we need to maintain, especially since you can use `mkDriver` to use an unsupported driver.
