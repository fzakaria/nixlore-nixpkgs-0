From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] podman-desktop: disable pnpm auto-bump & derive `.desktop` entry
Date: Mon, 29 Jun 2026 23:08:38 +0000
Message-ID: <536832.c4838172583@nixpkgs.nixlore.dev>
In-Reply-To: <536832@nixpkgs.nixlore.dev>
References: <536832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536832#issuecomment-4838172583
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is necessary to avoid pulling pnpm version that is now marked as vulnerable in the branch.
