From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmasterpassword{,-wayland}: fix broken char literals
Date: Sun, 15 Nov 2026 19:15:25 +0000
Message-ID: <588590.c6899809464@nixpkgs.nixlore.dev>
In-Reply-To: <588590@nixpkgs.nixlore.dev>
References: <588590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588590#issuecomment-6899809464
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for fixing this. Upstream has fixed this, but there hasn't been a release for a while. I tried building the latest commit from upstream's `main` branch and there are other build errors. Instead of vendoring our own patch, I'd suggest using the patch from this upstream commit: https://github.com/bkueng/qMasterPassword/commit/2b222bc2dba70b3f77e8cd8b4862f47ac170e2b6
