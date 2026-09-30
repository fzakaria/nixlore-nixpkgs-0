From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mise: 2026.8.6 -> 2026.9.18
Date: Wed, 30 Sep 2026 15:21:32 +0000
Message-ID: <565961.c5914278716@nixpkgs.nixlore.dev>
In-Reply-To: <565961@nixpkgs.nixlore.dev>
References: <565961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565961#issuecomment-5914278716
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@betaboon Thanks for addressing the feedback. I tested the updated PR natively on x86_64-linux, aarch64-linux, and aarch64-darwin. The package builds and all enabled tests pass on each platform, including the version and usage-compatibility passthru tests. The corrected skip selectors work as expected. Looks good to me!
