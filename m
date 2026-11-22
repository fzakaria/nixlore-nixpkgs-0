From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] translatelocally: fix build with gcc 16
Date: Sun, 22 Nov 2026 23:57:53 +0000
Message-ID: <591840.r6015224254@nixpkgs.nixlore.dev>
In-Reply-To: <591840@nixpkgs.nixlore.dev>
References: <591840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591840#pullrequestreview-6015224254
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

That's an annoying regression in GCC indeed.
It seems this is not the only package in nixpkgs affected by it.
Could we add an assertion or tracking issue to remove that workaround once a fix lands in GCC? (not blocking, just nice to have)

In any case, diff looks good to me; thanks!

Reviewed-by: pacien <pacien@users.noreply.github.com>
