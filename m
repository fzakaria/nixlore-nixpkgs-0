From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libraw: add patch for CVE-2026-135167
Date: Sat, 28 Nov 2026 02:52:34 +0000
Message-ID: <593437.r6095274055@nixpkgs.nixlore.dev>
In-Reply-To: <593437@nixpkgs.nixlore.dev>
References: <593437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593437#pullrequestreview-6095274055
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Builds
- Patch seems to be the one mentioned upstream and in the tracker
- Diffs look good to me
- I tried to run some test on a dng (Fancy name for TIFFs with extesions) image specifically containing lossless jpeg compression libraw provided programs and couldn't see something wrong. This should run the patched code though I did not confirm it further.

Reviewed-by: mBornand <mBornand@users.noreply.github.com>
