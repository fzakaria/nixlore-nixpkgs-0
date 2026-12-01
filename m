From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veloren: use mold over ld.gold
Date: Tue, 01 Dec 2026 18:07:55 +0000
Message-ID: <595943.c7320451872@nixpkgs.nixlore.dev>
In-Reply-To: <595943@nixpkgs.nixlore.dev>
References: <595943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595943#issuecomment-7320451872
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is what that patch does. Stdenv is linker-aware, you can't just put mold in nativebuildinputs.
