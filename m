From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] windows.mingw_w64: 12.0.0 -> 13.0.0
Date: Sun, 03 Aug 2025 15:44:11 +0000
Message-ID: <430515.c3148504629@nixpkgs.nixlore.dev>
In-Reply-To: <430515@nixpkgs.nixlore.dev>
References: <430515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430515#issuecomment-3148504629
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We shouldn't be using pkgsCross in packages, even for tests. Otherwise looks good though.

The primary consumer of this in nixpkgs is Wine, which definitely uses pkgsCross. How else are we supposed to cross compile?
