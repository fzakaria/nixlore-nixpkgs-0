From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm_1_9: mark as unsupported; kanidm_1_10: mark as unsupported
Date: Thu, 01 Oct 2026 21:47:13 +0000
Message-ID: <569179.c5941328691@nixpkgs.nixlore.dev>
In-Reply-To: <569179@nixpkgs.nixlore.dev>
References: <569179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569179#issuecomment-5941328691
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since it should backport without manual intervention let's add it for now.

Building it is, as you've noted, probably not that reasonable on some of the systems that are used to host it.
In some scenarios, it might be possible to work around it by only bumping past these commits after upgrading, but that's also fiddly, even if it's possible.

Given that there is a month long warning prior to marking it as unsupported it could be somewhat justified though in my opinion. Especially if that means unsupported happens. But yeah, also not that ideal.
