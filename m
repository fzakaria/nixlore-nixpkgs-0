From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] styluslabs-write{,-bin}: update, add update script, and refactor
Date: Fri, 10 Oct 2025 20:46:05 +0000
Message-ID: <437318.c3392267816@nixpkgs.nixlore.dev>
In-Reply-To: <437318@nixpkgs.nixlore.dev>
References: <437318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437318#issuecomment-3392267816
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Also very strangely, if I use the current master branch of upstream as source, it fails with `Failed loading SDL3 library.` at runtime, but the error disappears if I set `DEBUG=1` in make flags.~~ It seems that the error happens when I enable `SANITIZE=1`, so never mind.
