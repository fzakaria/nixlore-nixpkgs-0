From: "brw" <brw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vivaldi-ffmpeg-codecs: 123075 -> 0-unstable-2026-05-18 and adapt update script to new versioning scheme
Date: Fri, 31 Jul 2026 06:52:54 +0000
Message-ID: <547639.c5140178410@nixpkgs.nixlore.dev>
In-Reply-To: <547639@nixpkgs.nixlore.dev>
References: <547639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547639#issuecomment-5140178410
X-GitHub-Login: brw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I will simply note that 1) the update script is now broken as written and 2) This does not need the 0-unstable prefix nor the `-git` suffix. You're not building from an unreleased git commit (which is when you would use those two things) and the date is a perfectly fine version number.

I also don't think it should have unstable in the version string but reading the versioning guidelines it seems like this is how it's supposed to be? I wasn't sure if the guidelines should be followed to the letter or if it was fine to deviate from it, but I figured someone would correct me if I was wrong about it.

I'm not sure what's wrong with the `-git` suffix. That just seems to be how upstream now names its versions, unless I'm misinterpreting the thread I linked.

> Frankly, I'm disappointed how this merge was pushed through in an hour without even a review. If this is how vivaldi maintenance is going to go, I want no part of it.

Perhaps I should've marked this PR as a draft until my questions were properly answered or made an issue instead. The whole update situation regarding this package seems a bit confusing so the PR description ended up with more questions than I thought. I was not expecting it to be pushed through this quickly either and I'm not sure why that happened.

In what way is the update script now broken exactly? I've tested it by changing all of the values and running `maintainers/scripts/update.nix` and it seems to work fine, but if I'm missing something I'd like to hear it. I definitely appreciate that you got the update script working again in the first place, it's great! I was genuinely just trying to improve it and expected that if I made mistakes they'd be corrected before being merged, especially given that I'm still kinda new here. I'm sorry if this was a bad experience for you, that was definitely not my intention :(
