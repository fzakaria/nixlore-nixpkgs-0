From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.11] julia_111{,-bin}: mark as vulnerable
Date: Wed, 03 Dec 2025 22:48:18 +0000
Message-ID: <467581.r3537237370@nixpkgs.nixlore.dev>
In-Reply-To: <467581@nixpkgs.nixlore.dev>
References: <467581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467581#pullrequestreview-3537237370
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'd be against this; see my comment here: https://github.com/NixOS/nixpkgs/pull/467579#pullrequestreview-3537232097

To re-iterate a point from over there: official Julia does not use the term "end-of-life," it just has "no longer actively maintained branches." But these tend to be very stable and are part of some risk intolerant users' workflows. Surely that doesn't constitute a "known vulnerability."
