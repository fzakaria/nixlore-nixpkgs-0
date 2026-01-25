From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smpq: remove override
Date: Sun, 25 Jan 2026 19:51:15 +0000
Message-ID: <483685.c3797150065@nixpkgs.nixlore.dev>
In-Reply-To: <483685@nixpkgs.nixlore.dev>
References: <483685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483685#issuecomment-3797150065
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For reference, this PR reverts [616be97](https://github.com/NixOS/nixpkgs/commit/616be9785f91100fa43ebb2daa8ef23a01dcfb41) by @AndersonTorres from #305444 . I don't understand what was the motivation to perform that override...

Thanks for noticing that! It looks like it was because of https://github.com/NixOS/nixpkgs/pull/305444#issuecomment-2071245293. I don't see see any such mismatches when building now.
