From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] nixos-rebuild-ng: fix too long TMPDIR detection
Date: Mon, 27 Jul 2026 19:27:32 +0000
Message-ID: <546399.r4790752157@nixpkgs.nixlore.dev>
In-Reply-To: <546399@nixpkgs.nixlore.dev>
References: <546399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546399#pullrequestreview-4790752157
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Backported because https://github.com/NixOS/nixpkgs/pull/524882 was backported, which gives us a finite (but sometimes longer!) path. This ensures things always work.

Reviewed-by: jfly <jfly@users.noreply.github.com>
