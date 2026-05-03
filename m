From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.mkDerivation: prepare for structuredAttrs
Date: Sun, 03 May 2026 19:08:12 +0000
Message-ID: <502579.c4366938071@nixpkgs.nixlore.dev>
In-Reply-To: <502579@nixpkgs.nixlore.dev>
References: <502579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502579#issuecomment-4366938071
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just commenting on the first commit. I can follow your reasoning for flags to the builder, but not for dependencies or other arguments. These other changes, that I commented on, just make the diff (and the code!) noisier, imho.

I disagree with the 'noisier' part (or I wouldn't have made the changes) - I find these long mixes of `optional` and `optionals` to be borderline unreadable because they don't guide the eye in regular patterns, as well as bug-prone (and regularizing them uncovered an actual bug). But I agree that the changes are not directly necessary for structuredAttrs.
