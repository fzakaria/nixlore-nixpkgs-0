From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Sat, 26 Jul 2025 20:29:48 +0000
Message-ID: <426401.c3123352979@nixpkgs.nixlore.dev>
In-Reply-To: <426401@nixpkgs.nixlore.dev>
References: <426401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426401#issuecomment-3123352979
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll leave the _revert-PUBLIC.patch_ in there? I still have no idea what that one is about though

@benaryorg I don't know details about that either. I'd say let's leave it in if it works.

---

I made a mini cleanup to my commits for posterity: https://github.com/nh2/nixpkgs/compare/924ab7b0eeb4f1970101f6b7d9949bb9aeda232e...1f04837ef825573641bfa28b30ae7b072eaed40b (I had put the revived snappy 1.2.1 into the wrong commit; I fixed that here to not confuse myself in the future)
