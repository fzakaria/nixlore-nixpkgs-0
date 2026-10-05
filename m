From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zammad: 7.1.3 -> 7.2.2
Date: Mon, 05 Oct 2026 13:59:26 +0000
Message-ID: <568263.c5995991916@nixpkgs.nixlore.dev>
In-Reply-To: <568263@nixpkgs.nixlore.dev>
References: <568263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568263#issuecomment-5995991916
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly not as a drop-in, we tested that internally last week. Several patches to Zammad would be required to make it work (hard coded ES version checks, different types for initial DB creation and more fun awaits).
