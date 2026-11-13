From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper-estimator: Fix missing `libgit2` dependencies
Date: Fri, 13 Nov 2026 14:26:48 +0000
Message-ID: <587557.r5892199383@nixpkgs.nixlore.dev>
In-Reply-To: <587557@nixpkgs.nixlore.dev>
References: <587557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587557#pullrequestreview-5892199383
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notes:
- upstream is archived https://github.com/Annex-Engineering/klipper_estimator
- There is a fork https://github.com/ste94pz/klipper_estimator, though I don't know anything more about it.

Moving to a fork might solve other problems, like other outdated libraries from 2 years ago. But it is more work for sure. I don't know how much it is compatible with the original. I had a really short look at the diffs. An other set of eyes on it wouldn't be bad if we wan't to go in that direction.

Of course I am not implying that you have to do this.
