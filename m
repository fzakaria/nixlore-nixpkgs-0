From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.26.2 -> 1.26.3
Date: Thu, 10 Dec 2026 05:31:45 +0000
Message-ID: <599935.c7576184269@nixpkgs.nixlore.dev>
In-Reply-To: <599935@nixpkgs.nixlore.dev>
References: <599935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599935#issuecomment-7576184269
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210053145.JTHGGexYJlP_bM4sSUdEwkkaDXPLX0HJDHXznlH9A1E@z>

> Rebuild: linux 32163

Current staging-next only has ~12k aarch64-linux left.  (the other platforms are long done but they're faster anyway, so they don't matter for the decision really)  So I don't think it's suitable.

Also it won't help with the two stable branches.  If you want to improve this significantly in future, it's probably not difficult:
https://discourse.nixos.org/t/security-fixes-should-bypass-staging-unbound-cve-batch-as-a-case-study/78147/11
