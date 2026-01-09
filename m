From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agdaPackages.lib: drop
Date: Fri, 09 Jan 2026 20:30:27 +0000
Message-ID: <462386.r3645482230@nixpkgs.nixlore.dev>
In-Reply-To: <462386@nixpkgs.nixlore.dev>
References: <462386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462386#pullrequestreview-3645482230
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There seem to be two changes here:

1. Make `agdaPackages.lib` not extend `lib`.
2. Flatten `agdaPackages.lib` into `agdaPackages`.

Perhaps 1 makes sense (I don't know, could you explain why you want to "reduce the locations lib gets exposed in"? Is there a tracking issue for this or something?).

I'm not convinced by 2, however; I'd like to avoid mixing packages and lib functions as much as possible.
