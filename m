From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ceph: 20.2.1 -> 20.2.2
Date: Thu, 18 Jun 2026 01:21:07 +0000
Message-ID: <532516.r4520733641@nixpkgs.nixlore.dev>
In-Reply-To: <532516@nixpkgs.nixlore.dev>
References: <532516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532516#pullrequestreview-4520733641
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Eyeballing it; LGTM.
I didn't check the tests yet as I don't have the capacity to do so rn, but in the end those are tests, if I have any issues with them I can always bring it up later.
Either way, thank you very much for those (and the other changes)!

I did kick off [an eval of my current fleet with this PR](https://hydra.cloud.bsocat.net/eval/1137803), and will see if I get to rolling this out on at least some of my hosts tomorrow-ish.
You can either wait until then, or merge early at your discretion [if the package builds succeed in that eval](https://hydra.cloud.bsocat.net/build/1138482).
I did build *ceph.src* locally, so at the very least the tarball hash should be alright, plus it's first going to unstable anyway.
Before backporting this I'd like to have at least one of my clusters upgraded first.

Reviewed-by: benaryorg <benaryorg@users.noreply.github.com>
