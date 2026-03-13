From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: remove unused build inputs
Date: Fri, 13 Mar 2026 13:47:39 +0000
Message-ID: <498294.r3944157927@nixpkgs.nixlore.dev>
In-Reply-To: <498294@nixpkgs.nixlore.dev>
References: <498294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498294#pullrequestreview-3944157927
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

These non-dependencies are historic relics. A few years ago, rdma-core was needed to configure ROCE interfaces. This can now be done directly with iproute2.

Reviewed-by: markuskowa <markuskowa@users.noreply.github.com>
