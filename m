From: "Azelphur" <Azelphur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfin-desktop: video no longer plays
Date: Tue, 12 May 2026 21:13:35 +0000
Message-ID: <519073.c4434887630@nixpkgs.nixlore.dev>
In-Reply-To: <519073@nixpkgs.nixlore.dev>
References: <519073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519073#issuecomment-4434887630
X-GitHub-Login: Azelphur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround is to set `QTWEBENGINE_FORCE_USE_GBM=0` - but yea it's broken

They broke various things in this release too, like XF8Back no longer goes back.
