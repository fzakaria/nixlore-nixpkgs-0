From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icu: fix GCC 15 build on MinGW
Date: Fri, 02 Jan 2026 18:50:28 +0000
Message-ID: <476274.c3706022633@nixpkgs.nixlore.dev>
In-Reply-To: <476274@nixpkgs.nixlore.dev>
References: <476274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476274#issuecomment-3706022633
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks reasonable, but as it causes rebuilds on non-cross, it should target `staging`
