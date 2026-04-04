From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dropbox: drop support for i686; 217.4.4417 -> 246.4.3513
Date: Sat, 04 Apr 2026 13:23:21 +0000
Message-ID: <502849.c4187112007@nixpkgs.nixlore.dev>
In-Reply-To: <502849@nixpkgs.nixlore.dev>
References: <502849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502849#issuecomment-4187112007
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Release notes: I think it's a bit of a grey area, we are not removing a whole package and it's not really a breaking change to NixOS as a whole. We just drop it from a tier 3 platform where breaking builds are not channel blocking or such. And as there's no CI for i686 anymore, that presumably happens from time to time.

* Backport: Yeah that's a good point for a separate PR: sorry. The update can be backported, especially if the current version does not work with dropbox any more (I don't use dropbox, so I wouldn't know). 
Dropping support for a platform would generally be considered a not backwards-compatible change and therefore not backportable, but as the i686 package is even older and therefore presumably already broken in the latest release I guess it's a bit of grey zone as well?
