From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "treewide: drop usage of nixfmt-rfc-style alias"
Date: Wed, 13 Aug 2025 17:59:12 +0000
Message-ID: <433437.c3184912146@nixpkgs.nixlore.dev>
In-Reply-To: <433437@nixpkgs.nixlore.dev>
References: <433437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433437#issuecomment-3184912146
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are probably a few individual cases of documentation that could refer to "nixfmt" the project instead of nixfmt hhe package.

I skimmed the diff and didn't see any situations in docs where we're clearing disambiguating between the project and the executable name. So I left these entirely reverted. But please feel free to leave comments on individual lines where you think they should change.

> but there are also cases of update scripts - and IIRC, these have been changed already.

I've added a commit that drops usage of nixfmt-rfc-style alias in update scripts.
