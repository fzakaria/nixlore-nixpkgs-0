From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: fix build with boost 1.89
Date: Fri, 20 Feb 2026 10:26:19 +0000
Message-ID: <492238.c3932921439@nixpkgs.nixlore.dev>
In-Reply-To: <492238@nixpkgs.nixlore.dev>
References: <492238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492238#issuecomment-3932921439
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay, vtk explicitly find boost component according to libLAS_VERSION, what we want (compatible with boost 1.89 ) is a develop version of libLAS versioned 1.8.2b1.

This worked much better than I expected. Bumping to an unstable commit in https://github.com/NixOS/nixpkgs/pull/492224.
