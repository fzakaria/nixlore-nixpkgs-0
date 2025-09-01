From: "Ch1keen" <Ch1keen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] volanta: 1.12.0 -> 1.12.4
Date: Mon, 01 Sep 2025 13:26:41 +0000
Message-ID: <438492.c3242377122@nixpkgs.nixlore.dev>
In-Reply-To: <438492@nixpkgs.nixlore.dev>
References: <438492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438492#issuecomment-3242377122
X-GitHub-Login: Ch1keen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've addressed this issue. Finally I figured out why: Ubuntu 24.04 LTS ships with hardened AppArmor, and it [restricts](https://ubuntu.com/blog/ubuntu-23-10-restricted-unprivileged-user-namespaces) the `bwrap` (bubblewrap) feature. [It was a common complaint on Ubuntu 24.04 LTS](https://etbe.coker.com.au/2024/04/24/ubuntu-24-04-bubblewrap/).

I knew that the error could not be reproduced in NixOS. I wondered if it is a problem of reproducibility.

Sorry for disturbing.
