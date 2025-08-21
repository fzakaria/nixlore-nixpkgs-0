From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Get julia working on aarch64-darwin (redux)
Date: Thu, 21 Aug 2025 12:48:19 +0000
Message-ID: <434986.r3140522313@nixpkgs.nixlore.dev>
In-Reply-To: <434986@nixpkgs.nixlore.dev>
References: <434986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434986#pullrequestreview-3140522313
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This does seem to work, thanks!

> We could potentially send the `find -exec codesign` output to `/dev/null`, but I think it's harmless enough?

Yeah could you just add a code comment saying to expect that output?

Reviewed-by: samestep <samestep@users.noreply.github.com>
