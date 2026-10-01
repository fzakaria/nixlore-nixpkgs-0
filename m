From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.clr: do not define __noinline__ for host compilers
Date: Thu, 01 Oct 2026 09:33:01 +0000
Message-ID: <568812.r5377503001@nixpkgs.nixlore.dev>
In-Reply-To: <568812@nixpkgs.nixlore.dev>
References: <568812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568812#pullrequestreview-5377503001
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,
Thanks a lot for the fix.
Can we use `substituteInPlace` in `postPatch` for this one-liner please?
