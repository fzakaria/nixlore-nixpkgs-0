From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm: refactor fetchDeps and configHook to top-level attributes
Date: Mon, 15 Dec 2025 15:51:44 +0000
Message-ID: <469437.r3578864200@nixpkgs.nixlore.dev>
In-Reply-To: <469437@nixpkgs.nixlore.dev>
References: <469437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469437#pullrequestreview-3578864200
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff looks good. I noticed a some cases of unpinning pnpm by changing `pnpm_10` to `pnpm`, and a few cases of pinning it. I don't have problems with it, we will deal with it when `pnpm_11` gets released.

I built a few packages and probably there are no issues, but just to be sure I'll rebuild packages and pnpm deps soon.

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
