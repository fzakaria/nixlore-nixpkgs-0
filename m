From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.gsconnect: 66 -> 67
Date: Mon, 10 Nov 2025 14:33:30 +0000
Message-ID: <460346.r3443566938@nixpkgs.nixlore.dev>
In-Reply-To: <460346@nixpkgs.nixlore.dev>
References: <460346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460346#pullrequestreview-3443566938
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

r-ryantm doesn't update only packages with a `passthru.updateScript`! Here are some examples:

- https://github.com/NixOS/nixpkgs/pull/458695
- https://github.com/NixOS/nixpkgs/pull/446496
- https://github.com/NixOS/nixpkgs/pull/458667
- https://github.com/NixOS/nixpkgs/pull/460144

And I get very recent updates to these packages all the time. I can testify that some packages with trivial updates don't get updates as good as these packages, but I'm certain `passthru.updateScript` has nothing to do with it.
