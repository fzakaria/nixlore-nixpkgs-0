From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrfs: add autoBalance option
Date: Mon, 14 Sep 2026 05:40:53 +0000
Message-ID: <540675.c5659543986@nixpkgs.nixlore.dev>
In-Reply-To: <540675@nixpkgs.nixlore.dev>
References: <540675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540675#issuecomment-5659543986
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how about enabling dynamic reclaim instead? it corresponds to "autobalance but only when there is less than 10G unallocated"

As far as I know you can not really control the time when this reclaim happens, so `autoBalance` still has its use.
Maybe adding another option `autoReclaim` to configure this would make sense?
-> It turns out there is already an open pr for that: #527555
