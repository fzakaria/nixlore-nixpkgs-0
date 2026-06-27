From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] pnpm_10_29_2: mark insecure
Date: Sat, 27 Jun 2026 08:33:08 +0000
Message-ID: <535896.c4816105715@nixpkgs.nixlore.dev>
In-Reply-To: <535896@nixpkgs.nixlore.dev>
References: <535896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535896#issuecomment-4816105715
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it really necessary to break ~17 STABLE packages for this?
The electron-builder version that fixed this only became the latest in 2 weeks ago, upstream packages and we just didn't have enough time to catch up.
