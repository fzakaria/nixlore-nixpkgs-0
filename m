From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: support building from source repositories
Date: Tue, 06 Oct 2026 15:59:48 +0000
Message-ID: <570813.c6020214722@nixpkgs.nixlore.dev>
In-Reply-To: <570813@nixpkgs.nixlore.dev>
References: <570813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570813#issuecomment-6020214722
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, cross-compiling, my old nemesis…

I'm slightly surprised the Claude-generated changes work: I'd have thought that'd end up pointing to the same `curl-config` as putting the package in `nativeBuildInputs`. I _think_ there might be another option that just lists the package in one of the less-frequently-used cross-compilation build inputs, and I want to have a bit of a play around with that.

(I'm not sure I can _articulate_ why providing something in one of the build inputs feels less fragile to me than setting build flags, but I definitely have a reasonably strong sense that build flags should be avoided if the build environment can be set up so that they're not needed…)

I'll mark this PR as a draft while I'm still digging.
