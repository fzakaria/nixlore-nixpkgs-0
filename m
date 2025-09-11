From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.options.optionAttrSetToDocList: add `visible = "transparent"`
Date: Thu, 11 Sep 2025 13:14:03 +0000
Message-ID: <441782.r3211362840@nixpkgs.nixlore.dev>
In-Reply-To: <441782@nixpkgs.nixlore.dev>
References: <441782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441782#pullrequestreview-3211362840
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, and the test is much appreciated.

We now cover the whole (self:Bool × children:Bool) space and while arguably that would be a cleaner representation (with children defaulting to the value of self), but I'd prefer to save that refactor for a major revision where we can implement it without evaluation memory overhead (virtually all docs things under a single `mkOption` attr).

I did notice duplicate and out of date docs in the NixOS manual, but that's also out of scope for this PR.

So just that one suggestion and then I think it's ready for merge.
