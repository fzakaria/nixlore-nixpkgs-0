From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-containers: allow hard-coding container veth MAC address & add IPv6 SLAAC test case
Date: Sun, 03 May 2026 23:12:18 +0000
Message-ID: <462775.r4216965445@nixpkgs.nixlore.dev>
In-Reply-To: <462775@nixpkgs.nixlore.dev>
References: <462775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462775#pullrequestreview-4216965445
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is looking good :) I have been working on a similar test recently for the RFC108 container solution, and I will admit I learned a thing from this change (wrt privacy extensions). This all looks correct based on my understanding of networkd and SLAAC . I'd be happy to merge.

Reviewed-by: m1cr0man <m1cr0man@users.noreply.github.com>
