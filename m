From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchsvn: add tag parameter support
Date: Thu, 12 Feb 2026 13:25:20 +0000
Message-ID: <489173.r3791003303@nixpkgs.nixlore.dev>
In-Reply-To: <489173@nixpkgs.nixlore.dev>
References: <489173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489173#pullrequestreview-3791003303
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I really wish all the fetchers used sensible names instead of doing regex matches on `rev`… even in fetchers that don’t have a concept of `rev` like Darcs & Fossil. I wonder if we should allow this outlier as a step in the right direction in naming??
