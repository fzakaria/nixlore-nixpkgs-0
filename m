From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "rr: enable 32bit support"
Date: Sun, 14 Jun 2026 03:12:59 +0000
Message-ID: <531138.r4492348917@nixpkgs.nixlore.dev>
In-Reply-To: <531138@nixpkgs.nixlore.dev>
References: <531138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531138#pullrequestreview-4492348917
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sorry I missed this earlier. Reverting does fix it, but #531320 would also fix it while keeping 32-bit support enabled on x86.

I would lean towards fixing forward since that PR looks ready to merge, but in case I missed anything I'm not opposed to reverting first either.

Reviewed-by: aij <aij@users.noreply.github.com>
