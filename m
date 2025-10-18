From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] idris2: Move to by-name, clean-up, add `withPackages` helper, make unwrapped compiler
Date: Sat, 18 Oct 2025 01:23:22 +0000
Message-ID: <445120.r3352444050@nixpkgs.nixlore.dev>
In-Reply-To: <445120@nixpkgs.nixlore.dev>
References: <445120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445120#pullrequestreview-3352444050
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see you've made some additional refactoring changes since I last looked at the files. I can't recall off the top of my head whether it is easy to stop Idris2 from building the stdlibs while also running a bootstrap build -- were you able to sanity check that defining the stdlibs (prelude, base, test, etc.) are only built once (other than the bootstrap pass, perhaps)? Just curious if we are building them twice now since that's a bit of unnecessary build time.
