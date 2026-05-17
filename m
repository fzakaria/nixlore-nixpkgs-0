From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pass-git-helper: 4.1.0 -> 4.3.0
Date: Sun, 17 May 2026 16:58:45 +0000
Message-ID: <521275.c4471567445@nixpkgs.nixlore.dev>
In-Reply-To: <521275@nixpkgs.nixlore.dev>
References: <521275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521275#issuecomment-4471567445
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no need to quote command substitution in an assignment, but it also doesn't hurt. It's definitely preferable to use `preBuild` or `preCheck` to temporarily set `HOME`. It is also documented this way: https://nixos.org/manual/nixpkgs/stable/#common-issues
