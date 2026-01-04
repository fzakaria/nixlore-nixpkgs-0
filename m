From: "davidkern" <davidkern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.11.1 -> 0.12.2
Date: Sun, 04 Jan 2026 16:28:52 +0000
Message-ID: <428369.c3708227574@nixpkgs.nixlore.dev>
In-Reply-To: <428369@nixpkgs.nixlore.dev>
References: <428369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428369#issuecomment-3708227574
X-GitHub-Login: davidkern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Are you OK with this going out and devendoring where we can in #476455? zstd is definitely on my list in addition to the ones I've already done.

Notably capstone used by tracy 0.12.2 (this PR) is `6.0.0-Alpha1` and 0.13.1 (my PR) uses `6.0.0-Alpha5`. Upstream has good reason to be using those as it is related directly to what tracy needs to support, and it does not work with the 5.x capstone in nixpkgs (I tried).

Right now nixpkgs is about 9 months out of date from upstream and developers are using workarounds (like wine) to get a working profiler for their projects.
