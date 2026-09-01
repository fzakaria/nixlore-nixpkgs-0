From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: support aarch64-darwin
Date: Tue, 01 Sep 2026 05:46:37 +0000
Message-ID: <542339.r5074400925@nixpkgs.nixlore.dev>
In-Reply-To: <542339@nixpkgs.nixlore.dev>
References: <542339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542339#pullrequestreview-5074400925
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Verified the rebase against the checked branch: the linux output is byte-identical to master by construction, the darwin derivation evaluates clean against the pinned 4.3.73 zip, and the update-disabling hardening survives intact. Thanks for confirming the native aarch64-darwin build.

Reviewed-by: zh4ngx <zh4ngx@users.noreply.github.com>
