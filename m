From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.43.0 -> 0.44.1
Date: Mon, 01 Jun 2026 06:01:03 +0000
Message-ID: <525473.c4589956353@nixpkgs.nixlore.dev>
In-Reply-To: <525473@nixpkgs.nixlore.dev>
References: <525473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525473#issuecomment-4589956353
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about adding `ripgrepPath` as the first element of the `candidatePaths` list in `ripGrep.ts` as well, instead of injecting code after the method signature?
Right after `const candidatePaths = [`.

Alternatively, should we just drop the hard-coded `ripgrepPath` altogether since the fallback works now?
