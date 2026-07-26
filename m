From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] dbeaver-bin: 26.0.5 -> 26.1.3
Date: Sun, 26 Jul 2026 09:03:45 +0000
Message-ID: <545847.c5082827197@nixpkgs.nixlore.dev>
In-Reply-To: <545847@nixpkgs.nixlore.dev>
References: <545847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545847#issuecomment-5082827197
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Automatic backport for this package won't be possible until the next release cycle, since stable still supports x86_64-darwin, but unstable doesn't since https://github.com/NixOS/nixpkgs/pull/541145, and we shouldn't backport the latter since it's a breaking change.
