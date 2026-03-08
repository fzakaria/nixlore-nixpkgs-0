From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pnpm_10: 10.29.2 -> 10.30.3
Date: Sun, 08 Mar 2026 10:26:21 +0000
Message-ID: <497702.c4018796522@nixpkgs.nixlore.dev>
In-Reply-To: <497702@nixpkgs.nixlore.dev>
References: <497702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497702#issuecomment-4018796522
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cdxgen` is newly failing, at first sight it looks like yet another instance of upstream breaking our hashes.

Reported this to upstream: https://github.com/pnpm/pnpm/issues/10909.

In this PR I rolled back to the last working 10.30.3 version to minimize the breakages in a single merge.
