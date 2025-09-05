From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usage: 2.1.1 -> 2.2.2
Date: Fri, 05 Sep 2025 07:12:10 +0000
Message-ID: <438766.c3257315089@nixpkgs.nixlore.dev>
In-Reply-To: <438766@nixpkgs.nixlore.dev>
References: <438766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438766#issuecomment-3257315089
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, isnt it the case of the sandbox setting? see https://github.com/NixOS/nixpkgs/pull/436262#issuecomment-3217279978
gha failed, but my local build on intel darwin succeeded.

In https://github.com/NixOS/nixpkgs/pull/437516#issuecomment-3228535947 I see it failed for relaxed, but at the same time ofborg reports success for aarch64-darwin.
TL;DR for me it's totally fine to merge this. The darwin failures are not connected with `usage`.
