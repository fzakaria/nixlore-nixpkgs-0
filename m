From: "Freax13" <Freax13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfin-desktop: video no longer plays
Date: Wed, 16 Sep 2026 05:43:35 +0000
Message-ID: <519073.c5692626771@nixpkgs.nixlore.dev>
In-Reply-To: <519073@nixpkgs.nixlore.dev>
References: <519073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519073#issuecomment-5692626771
X-GitHub-Login: Freax13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix made jellyfin-desktop crash on my system (the crash looks very similar to the one noted in this comment: https://github.com/NixOS/nixpkgs/issues/519073#issuecomment-4603556632).

Interestingly, setting `QTWEBENGINE_FORCE_USE_GBM=1` fixes the issue on my system and everything appears to be working.
