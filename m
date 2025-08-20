From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: 0.9.71 -> 0.9.72
Date: Wed, 20 Aug 2025 21:23:28 +0000
Message-ID: <434847.r3138283848@nixpkgs.nixlore.dev>
In-Reply-To: <434847@nixpkgs.nixlore.dev>
References: <434847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434847#pullrequestreview-3138283848
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

With this release, readest can connect to [local koreader sync servers](https://github.com/koreader/koreader-sync-server), but progress syncing doesn't appear to be correct, as it always pulls to the first page on the other device. This is likely an upstream issue, though, or I'm misconfiguring something.

Reviewed-by: eljamm <eljamm@users.noreply.github.com>
