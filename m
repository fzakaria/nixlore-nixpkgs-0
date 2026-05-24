From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] texlive: merge withDocs, tlDeps updates and remove texlive.combine from the documentation
Date: Sun, 24 May 2026 15:41:33 +0000
Message-ID: <523350.c4529195381@nixpkgs.nixlore.dev>
In-Reply-To: <523350@nixpkgs.nixlore.dev>
References: <523350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523350#issuecomment-4529195381
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are past the 26.05 branch off :(. Still, I am marking this PR for backport. Not a great move since I am changing the documentation, but the update is fully backward compatible, and if we don't get this into 26.05, removal of texlive.combine is effectively postponed by 6 months. Plus, I won't be able to work meaningfully since I'll be stuck on 26.05 for quite some time.
