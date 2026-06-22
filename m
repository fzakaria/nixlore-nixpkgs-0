From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: 5.4.1 -> 5.6.0
Date: Mon, 22 Jun 2026 17:17:53 +0000
Message-ID: <534312.c4770957478@nixpkgs.nixlore.dev>
In-Reply-To: <534312@nixpkgs.nixlore.dev>
References: <534312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534312#issuecomment-4770957478
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The changelog doesn't mention `xz` as a new dependency. Can you explain why this was added?

   Good catch. I added `xz` because the first failed 5.6.0 build printed repeated
 `liblzma.pc` pkg-config warnings via `libtiff`, but after retesting this was not actually
 required for the build. The real new build input is only `potrace`.

   I'll drop `xz` from the change.
