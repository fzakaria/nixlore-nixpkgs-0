From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: juce_recommended_lto_flags -> ffat-lto-objects
Date: Wed, 07 Jan 2026 14:20:31 +0000
Message-ID: <477589.c3719105445@nixpkgs.nixlore.dev>
In-Reply-To: <477589@nixpkgs.nixlore.dev>
References: <477589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477589#issuecomment-3719105445
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that the maintenance advantage of the approach taken in this PR is worth the _potential_ reproducibility penalty. If in the future someone will be strongly bothered by the lack of reproducibility in these packages, we can think of a better solution then.
