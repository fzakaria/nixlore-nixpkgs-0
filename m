From: "koxu1996" <koxu1996@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foundationdb: support aarch64-darwin
Date: Wed, 22 Jul 2026 05:30:38 +0000
Message-ID: <541795.c5042214121@nixpkgs.nixlore.dev>
In-Reply-To: <541795@nixpkgs.nixlore.dev>
References: <541795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541795#issuecomment-5042214121
X-GitHub-Login: koxu1996
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gentle bump - this is ready for review.

After the ld64 hardening fix landed on master, this slimmed down to a single foundationdb-only commit (`+38 / -9`, one file) with a very small rebuild footprint: `10.rebuild-darwin: 1-10`, `10.rebuild-linux: 0`. Non-Darwin derivations are unchanged (the x86_64-linux `.drv` is byte-for-byte identical to master), so it should be low-risk to review.

cc @thoughtpolice @kornholi (foundationdb maintainers) - would appreciate a review when you have a moment.
