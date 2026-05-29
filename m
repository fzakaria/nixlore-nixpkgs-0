From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: add static platforms to `badPlatforms`
Date: Fri, 29 May 2026 09:20:27 +0000
Message-ID: <524621.r4388290490@nixpkgs.nixlore.dev>
In-Reply-To: <524621@nixpkgs.nixlore.dev>
References: <524621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524621#pullrequestreview-4388290490
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yes, rdma-core static builds are currently broken as static build. However, that may be a fixable problem, since rdma-core supports "static providers", which are built in at compile time.

Reviewed-by: markuskowa <markuskowa@users.noreply.github.com>
