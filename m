From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.11] podman-desktop: 1.23.1 -> 1.26.2
Date: Fri, 10 Apr 2026 12:49:20 +0000
Message-ID: <508520.c4223845432@nixpkgs.nixlore.dev>
In-Reply-To: <508520@nixpkgs.nixlore.dev>
References: <508520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508520#issuecomment-4223845432
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a nodejs / pnpm version mismatch between the new package and what we have in release branch. This may require a patch in master to keep the versions aligned going forward...
