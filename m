From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.requests-sse: 0.5.3 -> 0.6.0b0
Date: Mon, 04 May 2026 04:21:49 +0000
Message-ID: <513360.c4368219996@nixpkgs.nixlore.dev>
In-Reply-To: <513360@nixpkgs.nixlore.dev>
References: <513360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513360#issuecomment-4368219996
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/overcat/requests-sse/issues/33#issuecomment-4044432018

There's a behavior change which is a breaking change. I think it's the reason why this was tagged as a pre-release and not a release.

---

I'd still suggest not merging any pre-releases which fix some bugs. If the upstream is not confident to mark it as a real release we should not be distributing it to users. Doesn't matter if it fixes some bugs. Unless it is a severe critical bugfix or security vulnerability fixes.

If some user wants to update to pre-releases they can do so via overlays. 

If the project only has pre-release tags and no release tags or some weird release process this doesn't apply of course.
