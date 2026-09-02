From: "jackboykin" <jackboykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_testing: 7.2-rc7 -> 7.3-rc1
Date: Wed, 02 Sep 2026 06:14:26 +0000
Message-ID: <558246.c5505325790@nixpkgs.nixlore.dev>
In-Reply-To: <558246@nixpkgs.nixlore.dev>
References: <558246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558246#issuecomment-5505325790
X-GitHub-Login: jackboykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pushed right as you enabled auto merge.

I dropped both PMF options. Adding the debug option for a single rc when the fix is already queued feels a bit wrong. I'll add `AMD_PMF_UTIL_SUPPORT` in whichever rc the fix lands.

if you'd rather both on still that's fine
