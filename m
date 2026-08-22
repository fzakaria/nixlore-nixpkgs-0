From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] libpqxx: Only override stdenv for GCC, not for clang
Date: Sat, 22 Aug 2026 12:19:58 +0000
Message-ID: <555183.c5380391894@nixpkgs.nixlore.dev>
In-Reply-To: <555183@nixpkgs.nixlore.dev>
References: <555183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555183#issuecomment-5380391894
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mindavi I just saw other PRs from the list in https://github.com/NixOS/hydra/pull/1866 getting backported, decided to do it for this one as well.
I think it won’t hurt anyone, since the library was essentially broken on macOS, but it will allow Hydra to be built on macOS in its own repo.
