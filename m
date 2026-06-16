From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "lib/systems: move kernel configuration out of the platform structure"
Date: Tue, 16 Jun 2026 05:21:13 +0000
Message-ID: <532148.c4715245565@nixpkgs.nixlore.dev>
In-Reply-To: <532148@nixpkgs.nixlore.dev>
References: <532148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532148#issuecomment-4715245565
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If there's no back-compat logic required, then we can skip the revert and just gate the assertion behind `oldestSupportedReleaseIsAtLeast 2611`
