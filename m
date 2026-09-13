From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] types.path.check: Avoid derivation instantiation
Date: Sun, 13 Sep 2026 16:59:09 +0000
Message-ID: <540399.r5191423472@nixpkgs.nixlore.dev>
In-Reply-To: <540399@nixpkgs.nixlore.dev>
References: <540399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540399#pullrequestreview-5191423472
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've added a test case to pin down the new behavior.
It doesn't work for `pathWith { inStore = true; }` yet, fwiw.

Reviewed-by: roberth <roberth@users.noreply.github.com>
