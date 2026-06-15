From: "haug1" <haug1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] faugus-launcher: 1.16.6 -> 1.20.4
Date: Mon, 15 Jun 2026 17:08:28 +0000
Message-ID: <531953.c4710370861@nixpkgs.nixlore.dev>
In-Reply-To: <531953@nixpkgs.nixlore.dev>
References: <531953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531953#issuecomment-4710370861
X-GitHub-Login: haug1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

P.S.: I tried downgrading [my fix mentioned in the issue](https://github.com/NixOS/nixpkgs/pull/508497), and I also can't reproduce it anymore, same as @RoGreat said. I'm not sure anymore whether backporting is necessary or not, what happened to me. 
Full story for me: I upgraded from 25.11 to 26.05, then faugus wouldn't launch an app anymore, complaining about Proton-GE not found. I thought that after applying the fix(setting `PROTONPATH` in wrapper's `preFixup`), it started working for me. But after removing the wrapper and updating flake the issue is gone, but I'm still on the same faugus-launcher version, so I'm not sure anymore, honestly..
