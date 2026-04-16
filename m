From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmpc: 1.3.1 -> 1.4.0
Date: Thu, 16 Apr 2026 19:50:33 +0000
Message-ID: <504502.c4262964267@nixpkgs.nixlore.dev>
In-Reply-To: <504502@nixpkgs.nixlore.dev>
References: <504502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504502#issuecomment-4262964267
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproduced. Bisected `libmpc` regression down to https://gitlab.inria.fr/mpc/mpc/-/commit/ff722784a8391f573c68cf47c03dbf7b359a90dd . Will try to extract a simple example from `gnome-calculator` and report upstream.
