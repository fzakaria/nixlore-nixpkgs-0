From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrfs: add autoBalance option
Date: Sat, 11 Jul 2026 10:06:03 +0000
Message-ID: <540675.c4944705645@nixpkgs.nixlore.dev>
In-Reply-To: <540675@nixpkgs.nixlore.dev>
References: <540675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540675#issuecomment-4944705645
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

how about enabling dynamic reclaim instead? it corresponds to "autobalance but only when there is less than 10G unallocated"
