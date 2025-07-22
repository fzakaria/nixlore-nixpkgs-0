From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ci/pinned: update
Date: Tue, 22 Jul 2025 13:50:10 +0000
Message-ID: <427437.c3102827676@nixpkgs.nixlore.dev>
In-Reply-To: <427437@nixpkgs.nixlore.dev>
References: <427437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427437#issuecomment-3102827676
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't find release notes for it, but I remember seeing a nix 2.30.1 with the CVE fix. I think we can just update the nix_2_30 package and block the CI pin until it has 2.30.1?

---

Also, due to changes in nixfmt we will need to do a treewide reformat and add that commit to `.git-blame-ignore-revs`.
