From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] debian-devscripts: Add missing dependencies
Date: Mon, 18 May 2026 16:00:13 +0000
Message-ID: <511906.c4479465786@nixpkgs.nixlore.dev>
In-Reply-To: <511906@nixpkgs.nixlore.dev>
References: <511906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511906#issuecomment-4479465786
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should check things that are either cheap to check, or someone cares about and adds a check. Asserting that cheap checks don't work adds churn, while _not all_ Debian devscripts are applicable outside Debian.
