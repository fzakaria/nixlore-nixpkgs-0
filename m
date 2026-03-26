From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raxml: fix build with gcc15
Date: Thu, 26 Mar 2026 09:42:47 +0000
Message-ID: <503688.c4133124891@nixpkgs.nixlore.dev>
In-Reply-To: <503688@nixpkgs.nixlore.dev>
References: <503688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503688#issuecomment-4133124891
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM

Alternatively https://github.com/stamatak/standard-RAxML/commit/f3214e02747a4d464b6e751d08759575bfe6114f which implements the same behavior by patching the code. This patch has been merged upstream but not yet released.
