From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfido2: update POSIX_C_SOURCE declaration to fix build on FreeBSD
Date: Sun, 07 Dec 2025 02:14:50 +0000
Message-ID: <468564.c3621494617@nixpkgs.nixlore.dev>
In-Reply-To: <468564@nixpkgs.nixlore.dev>
References: <468564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468564#issuecomment-3621494617
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe apply the patch only to FreeBSD using optionalString so this does not cause a massive rebuild on Linux? This could then target master instead of staging.
