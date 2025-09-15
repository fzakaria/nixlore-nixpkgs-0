From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pypy: fix installPhase
Date: Mon, 15 Sep 2025 15:10:08 +0000
Message-ID: <442224.c3292689939@nixpkgs.nixlore.dev>
In-Reply-To: <442224@nixpkgs.nixlore.dev>
References: <442224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442224#issuecomment-3292689939
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This got added in https://github.com/pypy/pypy/commit/1588a4edba29bbdd1614f9bddef5d302cf383539 upstream but disabled in https://github.com/pypy/pypy/commit/7802d0776064e3ad6406b22b34e6328917923aef due to portable builds which is not applicable to us. I've asked here https://github.com/pypy/pypy/pull/5015#issuecomment-3292653939 to reenable it again. I think I am going to patch that into postInstall to fix that.
