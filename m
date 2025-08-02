From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.systems, windows: Add MinGW tuple
Date: Sat, 02 Aug 2025 19:07:52 +0000
Message-ID: <430184.c3146675515@nixpkgs.nixlore.dev>
In-Reply-To: <430184@nixpkgs.nixlore.dev>
References: <430184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430184#issuecomment-3146675515
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The biggest difference is that musl and glibc are generally API-compatible. While MinGW and MSVC generally are not.

Yep, that's why we don't need to use the platform patterns much so far.  But this is the problem they solve, and we _can_ use them more as required.  That's what they're for.
