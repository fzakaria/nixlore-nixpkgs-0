From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvox: init at 8.26.2
Date: Tue, 07 Jul 2026 16:06:21 +0000
Message-ID: <496295.c4905831567@nixpkgs.nixlore.dev>
In-Reply-To: <496295@nixpkgs.nixlore.dev>
References: <496295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496295#issuecomment-4905831567
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AFAIK I can't set these because i'm using bundlerApp, but maybe I'm missing something?

I'm addressing the `__structuredAttrs` issue with PR #539303.
- #539303

After that, all packages constructed with `bundlerApp` will automatically use structured attributes.

It takes about half a moth for a merged `staging` PR to merge into the `master` branch.
If you would like to merge faster, you could workaround it with `overrideAttrs`.
(I would advise you do it in a separate commit next to the `openvox: init at ...` one to make it easy to revert.)
