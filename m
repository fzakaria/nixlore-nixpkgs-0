From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: 20.2.3 -> 20.2.4
Date: Fri, 21 Aug 2026 04:05:57 +0000
Message-ID: <554686.c5365056599@nixpkgs.nixlore.dev>
In-Reply-To: <554686@nixpkgs.nixlore.dev>
References: <554686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554686#issuecomment-5365056599
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a tentative commit `FIXUP: ceph.tests: Fix by making kernel kclient use older insecure keys` where I asked the Claude LLM to use the older insecure key type for the CephFS kernel kclient to see if it can be fixed.

Seems to work, but still needs thorough review. (I'm going on vacation for 2 weeks tomorrow so not sure I can finish that before.)
