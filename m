From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Fix spelling typos in docs and module comments
Date: Tue, 03 Mar 2026 04:36:31 +0000
Message-ID: <495442.c3988607465@nixpkgs.nixlore.dev>
In-Reply-To: <495442@nixpkgs.nixlore.dev>
References: <495442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495442#issuecomment-3988607465
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Besides [the issue I mentioned here][1], I find a few more issues in a quick look:
- Commit messages do not follow our [convention][2]
- Some commit messages are incorrect.  For example, [doc: fix typo Adresses -> Addresses in rl-2405](https://github.com/NixOS/nixpkgs/pull/495442/commits/e9e5f816cfc769a77d6977bee961d1f1d1d48907) contains more than just the Adresses typo.

@philiptaron I kindly suggest paying more attention when reviewing/merging PRs, even trivial ones.

[1]: https://github.com/NixOS/nixpkgs/pull/495442#discussion_r2870089105
[2]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions
