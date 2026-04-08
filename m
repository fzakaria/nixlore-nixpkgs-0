From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gzdoom: add missing cmakeFlags for darwin; use cmakeBool in cmakeFlags
Date: Wed, 08 Apr 2026 17:32:33 +0000
Message-ID: <506172.c4208182772@nixpkgs.nixlore.dev>
In-Reply-To: <506172@nixpkgs.nixlore.dev>
References: <506172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506172#issuecomment-4208182772
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like they recently fixed the issue on `uzdoom`'s side (https://github.com/UZDoom/UZDoom/issues/641). As for `gzdoom`, it's development has been pretty stale since the fork and no commits have been pushed for 5 months now, hopefully a fix will eventually gets there too.

I'm gonna close this PR, we will figure this out when `uzdoom` push a new release.
