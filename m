From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] colmap: 3.9.1 -> 3.12.5-unstable-openimageio, poselib: init at 2.0.5
Date: Sat, 06 Sep 2025 22:31:15 +0000
Message-ID: <438672.r3193935167@nixpkgs.nixlore.dev>
In-Reply-To: <438672@nixpkgs.nixlore.dev>
References: <438672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438672#pullrequestreview-3193935167
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Overall look good to me. I reviewed and did not test.

I mark as "Request changes" only because:

* the formatting CI fails; OK to merge from my side once that's fixed
* this needs to target `staging` because of `10.rebuild-linux: 5001+ `; probably because of the `libjpeg_turbo` patch removal revert
