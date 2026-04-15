From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] signal-desktop: minor improvements
Date: Wed, 15 Apr 2026 21:17:53 +0000
Message-ID: <506698.c4255548092@nixpkgs.nixlore.dev>
In-Reply-To: <506698@nixpkgs.nixlore.dev>
References: <506698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506698#issuecomment-4255548092
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marcin-serwin If you're going to deprecate `commandLineArgs`, you should

1. do it globally (lots of packages have such an option), and
2. provide a replacement solution that doesn't require a lot more code.

Since this PR does neither I am reverting [`60304c7`](https://github.com/NixOS/nixpkgs/pull/506698/commits/60304c712e2f68a3331cd7af142035262effa218) for now to avoid creating friction unnecessarily. (https://github.com/NixOS/nixpkgs/pull/510420)
