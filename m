From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lixPackageSets.lix_2_9{1,2}: drop
Date: Wed, 10 Sep 2025 20:28:57 +0000
Message-ID: <426260.c3276402782@nixpkgs.nixlore.dev>
In-Reply-To: <426260@nixpkgs.nixlore.dev>
References: <426260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426260#issuecomment-3276402782
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we make 2.93 the default rather than 2.92? AIUI it fixes perf regressions that 2.92 had or something?

yes. 2.93 has no known regressions over 2.92. both have a cache query perf regression over 2.91, fixed in 2.94.
