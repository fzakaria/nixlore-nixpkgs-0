From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg_25_experimental: init at 2.5.24
Date: Fri, 04 Dec 2026 12:58:28 +0000
Message-ID: <515601.c7412183331@nixpkgs.nixlore.dev>
In-Reply-To: <515601@nixpkgs.nixlore.dev>
References: <515601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515601#issuecomment-7412183331
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a slightly different version of this package in https://github.com/NixOS/nixpkgs/pull/597475. I really need a modern GnuPG so that I can use post-quantum algorithms. Maybe we can pick the fixed patches from my PR and integrate them here? Maybe we can add missing features of this PR into mine? In the end, I don't care that much. What care about is having GnuPG 2.5.x available in Nix ASAP. I think it's perfectly fine to merge something that not perfect and to then improve it gradually.
