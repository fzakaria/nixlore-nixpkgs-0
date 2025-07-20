From: "maxslarsson" <maxslarsson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uboot: add parallelization and makeFlags to configurePhase
Date: Sun, 20 Jul 2025 05:06:37 +0000
Message-ID: <425634.c3093208234@nixpkgs.nixlore.dev>
In-Reply-To: <425634@nixpkgs.nixlore.dev>
References: <425634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425634#issuecomment-3093208234
X-GitHub-Login: maxslarsson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of just passing in HOSTCC, we decided to open up a new PR that adds **all** required changes for UBoot to build from a Mac. It can be found at #426826
