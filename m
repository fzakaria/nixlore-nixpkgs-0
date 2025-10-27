From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windows: fix eval of some packages on linux
Date: Mon, 27 Oct 2025 12:30:31 +0000
Message-ID: <451244.c3451041019@nixpkgs.nixlore.dev>
In-Reply-To: <451244@nixpkgs.nixlore.dev>
References: <451244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451244#issuecomment-3451041019
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This makes those packages appear in search, not sure if this is the correct way to fix it.

After staring at `wrapCCWith` the last couple of days for quite a while, I believe this is fine to fix eval.
