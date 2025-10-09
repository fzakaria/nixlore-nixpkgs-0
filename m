From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.13.1 -> 0.14.0
Date: Thu, 09 Oct 2025 15:08:06 +0000
Message-ID: <450098.r3319429469@nixpkgs.nixlore.dev>
In-Reply-To: <450098@nixpkgs.nixlore.dev>
References: <450098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450098#pullrequestreview-3319429469
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Could you additionally check whether the python package builds?
Last time we didnt do that, K900 ended up having to apply a staging patch to fix that.

~~What is the protocol for backports?
We could upgrade 0.13.1 -> 0.13.3 -> 0.14.0, then do a manual backport of the first upgrade.~~

EDIT: ruff on release-25.05 is at 0.11.x, so we can't backport anyway. Going straight to 0.14 LGTM.

Reviewed-by: bengsparks <bengsparks@users.noreply.github.com>
