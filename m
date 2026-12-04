From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-26.05] openssl_3_6: backport security patches for 2026-12-01
Date: Fri, 04 Dec 2026 14:12:04 +0000
Message-ID: <596169.r6190450480@nixpkgs.nixlore.dev>
In-Reply-To: <596169@nixpkgs.nixlore.dev>
References: <596169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596169#pullrequestreview-6190450480
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for the backport effort! Changes look good. As these were all low severity items according to upstream, we didn't bother with backports for Cyberus Linux (the NixOS 26.05 based LTS), marked the package EOL and follow unstable/26.11 in the default to 3.5 LTS downgrade (#564262). But this should hopefully cover 3.6 for the rest of the upstream 26.05 support. 🤞

Note that backporting the downgrade may have larger fallout, so I'd advise against it for upstream 26.05. We maintain specific package sets for customers to catch issues and don't rebuild everything in `nixpkgs`.

Reviewed-by: snue <snue@users.noreply.github.com>
