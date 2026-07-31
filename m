From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vivaldi-ffmpeg-codecs: 123075 -> 0-unstable-2026-05-18 and adapt update script to new versioning scheme
Date: Fri, 31 Jul 2026 06:33:46 +0000
Message-ID: <547639.c5140050183@nixpkgs.nixlore.dev>
In-Reply-To: <547639@nixpkgs.nixlore.dev>
References: <547639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547639#issuecomment-5140050183
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will simply note that 1) the update script is now broken as written and 2) This does not need the 0-unstable prefix nor the `-git` suffix. You're not building from an unreleased git commit  (which is when you would use those two things) and the date is a perfectly fine version number.


P.S. You do realize that I put in significant time and effort to build a working update script? This merge was pushed through in an hour without even a review. That is incredibly disrespectful and I regret helping you.
