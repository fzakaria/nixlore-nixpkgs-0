From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] ruffle: 0.2.0-nightly-2025-11-16 -> 0.2.0-nightly-2025-11-29
Date: Fri, 12 Dec 2025 01:24:22 +0000
Message-ID: <468538.r3569907540@nixpkgs.nixlore.dev>
In-Reply-To: <468538@nixpkgs.nixlore.dev>
References: <468538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468538#pullrequestreview-3569907540
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I initially considered backporting ruffle nightly updates to stable but decided against it because users themselves can override ruffle to build for a newer release and using backports like so defeats the purpose of stable (I really can't check if there are regressions less apparent than "my collection of flash works don't run" and it's easier to do that in unstable than stable). 

But since this is in the 25.11 release range I'm okay with this going through, but if newer versions of ruffle don't include critical security fixes then I don't think we should make this a habit.

Reviewed-by: ghost <ghost@users.noreply.github.com>
