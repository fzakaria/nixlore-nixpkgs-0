From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: use jemalloc from Nixpkgs
Date: Thu, 07 May 2026 10:11:31 +0000
Message-ID: <517400.c4396197808@nixpkgs.nixlore.dev>
In-Reply-To: <517400@nixpkgs.nixlore.dev>
References: <517400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517400#issuecomment-4396197808
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, so `ty` is linked to `jemalloc` only on Linux? I can't build for Linux, so if someone can post a `ldd ty` that contains a reference to `jemalloc`, that would suffice for approval :)
