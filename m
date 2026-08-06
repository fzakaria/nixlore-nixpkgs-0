From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-26.05] calls: 49.1.1 -> 50.0
Date: Thu, 06 Aug 2026 16:54:59 +0000
Message-ID: <549878.r4876868289@nixpkgs.nixlore.dev>
In-Reply-To: <549878@nixpkgs.nixlore.dev>
References: <549878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549878#pullrequestreview-4876868289
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Should be acceptable for the release, the changelog doesn't list any breaking changes (although it's hard to define "breaking changes" for GUI applications, but I'm also not seeing any major visible changes)
- Verified that the package builds on `x86_64-linux`
- Verified basic functionality of the app (GUI opens, contacts are imported; I haven't tested actual calls) on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
