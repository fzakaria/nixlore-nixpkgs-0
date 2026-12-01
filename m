From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veloren: use mold over ld.gold
Date: Tue, 01 Dec 2026 17:40:19 +0000
Message-ID: <595943.c7319667032@nixpkgs.nixlore.dev>
In-Reply-To: <595943@nixpkgs.nixlore.dev>
References: <595943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595943#issuecomment-7319667032
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I built it with Mold and it started fine. I didn't try playing at all, but the menu loaded.

Do you need to use mold throughout stdenv? I think just using mold to link the final Rust binary is a better choice since that's what the upstream seems to want
