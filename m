From: "jeafleohj" <jeafleohj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.139.0 -> 0.141.0
Date: Sun, 21 Jun 2026 15:59:34 +0000
Message-ID: <532123.c4762516624@nixpkgs.nixlore.dev>
In-Reply-To: <532123@nixpkgs.nixlore.dev>
References: <532123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532123#issuecomment-4762516624
X-GitHub-Login: jeafleohj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@delafthi  I understand the issue appears to be the cached `openapv` substitute itself rather than the Codex update.

Is there any way to correct or invalidate the bad cache entry in this situation, or is it usually handled on the infrastructure side?

Also, if the build only succeeds when using `--fallback`, would that be considered a blocker for merge?
