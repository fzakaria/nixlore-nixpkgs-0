From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {ci/eval,release}: migrate supported systems to `top-level`
Date: Sun, 22 Feb 2026 19:43:56 +0000
Message-ID: <492103.c3941595797@nixpkgs.nixlore.dev>
In-Reply-To: <492103@nixpkgs.nixlore.dev>
References: <492103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492103#issuecomment-3941595797
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if the merge group failures are blocking or not; they don’t block queue entry, but I’m not sure if they’d happen the same way on merge. If they would, then I can split the creation of `release-supported-systems.json` out into a separate PR that could be merged before this one, though hopefully that’s not necessary… (OTOH, maybe this would temporarily break CI on the 25.11 branch before the backport is merged, as‐is?)
