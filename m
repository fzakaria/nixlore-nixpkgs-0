From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] raylib: 5.5-unstable-2026-01-20 -> 6.0
Date: Thu, 07 May 2026 06:42:15 +0000
Message-ID: <517458.c4394718367@nixpkgs.nixlore.dev>
In-Reply-To: <517458@nixpkgs.nixlore.dev>
References: <517458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517458#issuecomment-4394718367
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested `arkanoid` from `raylib-games` before and after the update. Previously, it was opening and working fine, but now it doesn't even open. Other games don't open as well. 

**PS:** `python313Packages.raylib-python-cffi` is already broken on darwin, so it shouldn't block this.
