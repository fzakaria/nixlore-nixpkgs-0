From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lixPackageSets.git.lix: fails to compile with `ERROR: Unknown option: "mimalloc".`
Date: Thu, 22 Oct 2026 01:45:00 +0000
Message-ID: <577149.c6330670908@nixpkgs.nixlore.dev>
In-Reply-To: <577149@nixpkgs.nixlore.dev>
References: <577149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577149#issuecomment-6330670908
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Figured out the bug. The source revision that `lixPackageSets.git.lix` is currently pinned on did not add the `mimalloc` option, which is causing it to fail. It's been declared upstream (see: https://git.lix.systems/lix-project/lix/src/branch/main/meson.options), so I guess we need to bump the source revision. I can make a PR for that.
