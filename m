From: "daylinmorgan" <daylinmorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim-unwrapped-2_2: drop pcre
Date: Sat, 30 May 2026 14:27:25 +0000
Message-ID: <525960.c4583093822@nixpkgs.nixlore.dev>
In-Reply-To: <525960@nixpkgs.nixlore.dev>
References: <525960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525960#issuecomment-4583093822
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we add a patch to std/pcre with something like `{.fatal: "NixOS no longer supports pcre1".}`.

Mainly, I don't want to bother upstream when a user unexpectedly runs in to this.
In devel there is `nre2` [now](https://github.com/nim-lang/Nim/pull/25696), but there is also arguably better third-party implementations like https://github.com/nitely/nim-regex which `nre2` is based on.
