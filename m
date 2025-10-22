From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] http-getter: fix build with cmake4
Date: Wed, 22 Oct 2025 00:11:05 +0000
Message-ID: <454200.r3363140607@nixpkgs.nixlore.dev>
In-Reply-To: <454200@nixpkgs.nixlore.dev>
References: <454200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454200#pullrequestreview-3363140607
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff and nixpkgs-review LGTM. (I see upstream didn't upgrade past 3.5, but I don't think that's worth not using their patch over, especially given that it contains another change to remove the use of a deprecated cURL function.)

Reviewed-by: mdaniels5757 <mdaniels5757@users.noreply.github.com>
