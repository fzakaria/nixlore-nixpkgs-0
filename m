From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lnx: unstable-2022-06-25 -> 0.9.0-master
Date: Tue, 05 May 2026 13:13:56 +0000
Message-ID: <516823.c4379574837@nixpkgs.nixlore.dev>
In-Reply-To: <516823@nixpkgs.nixlore.dev>
References: <516823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516823#issuecomment-4379574837
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `0.9.0-master` seems to be a floating tag, why not use `0.9.0`?

0.9.0 does not come with `Cargo.lock` so `fetchCargoVendor` will not work.
