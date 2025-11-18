From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopher64: fix build
Date: Tue, 18 Nov 2025 23:23:19 +0000
Message-ID: <462346.c3549857053@nixpkgs.nixlore.dev>
In-Reply-To: <462346@nixpkgs.nixlore.dev>
References: <462346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462346#issuecomment-3549857053
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, they have fixed it, but the second part of the commit doesn't apply because we're behind upstream by quite a lot.

I have tried to update the package, but it is very difficult to do so, because upstream wants to compile with clang nut using rust+clang on linux is very crappy.

I think it is fine to have this patch as is for now.
