From: "BenZuckier" <BenZuckier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: start each nspawn container in its own cgroup
Date: Tue, 01 Dec 2026 00:53:59 +0000
Message-ID: <595168.c7296866292@nixpkgs.nixlore.dev>
In-Reply-To: <595168@nixpkgs.nixlore.dev>
References: <595168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595168#issuecomment-7296866292
X-GitHub-Login: BenZuckier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh nice!
i had a similar PR i was sitting on, testing in my codebase (with 10+ heavy concurrent nixos tests) to make sure it behaved well. it handles cleanup and some other things a little nicer imo. happy to post it as a separate PR or drop the diff for comparison.
lmk! thanks
