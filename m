From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: virtualbox
Date: Fri, 10 Oct 2025 23:44:48 +0000
Message-ID: <449343.c3392598297@nixpkgs.nixlore.dev>
In-Reply-To: <449343@nixpkgs.nixlore.dev>
References: <449343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449343#issuecomment-3392598297
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like same issue as #450263 

seems like other distros applied [this](https://salsa.debian.org/pkg-virtualbox-team/virtualbox/-/blob/master/debian/patches/new-curl.patch?ref_type=heads) patch to fix it... though i'm not sure if that patch made it upstream or not yet, didn't look into it
