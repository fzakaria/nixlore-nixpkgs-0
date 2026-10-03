From: "curoky" <curoky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2: fix static build
Date: Sat, 03 Oct 2026 10:11:51 +0000
Message-ID: <569515.c5968135421@nixpkgs.nixlore.dev>
In-Reply-To: <569515@nixpkgs.nixlore.dev>
References: <569515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569515#issuecomment-5968135421
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@makefu Yes, thanks for suggesting it. I split the fix into the two upstream projects:

- https://github.com/radareorg/sdb/pull/327 — merged
- https://github.com/radareorg/radare2/pull/26886 — open as a draft while the vendored sdb revision catches up

Once the radare2 side is merged and available in the source used by nixpkgs, we should be able to drop this downstream patch.
