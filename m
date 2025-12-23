From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "fetchgit: take `postCheckout` to allow gathering revision and commit metadata without leaving `.git`"
Date: Tue, 23 Dec 2025 22:06:21 +0000
Message-ID: <473619.c3688088743@nixpkgs.nixlore.dev>
In-Reply-To: <473619@nixpkgs.nixlore.dev>
References: <473619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473619#issuecomment-3688088743
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> due to incomplete backward compatibility for tag fetching which seemed intended.

The incompatibility is not intended. Let me fix it.

Update: I pushed the fix to PR #473411.
