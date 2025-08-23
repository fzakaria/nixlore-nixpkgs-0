From: "Acture" <Acture@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flang: init at 20.x
Date: Sat, 23 Aug 2025 00:34:50 +0000
Message-ID: <428306.c3216012279@nixpkgs.nixlore.dev>
In-Reply-To: <428306@nixpkgs.nixlore.dev>
References: <428306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428306#issuecomment-3216012279
X-GitHub-Login: Acture
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like this was developed independently of https://github.com/NixOS/nixpkgs/pull/428306? That PR suggests that LLVM 21 made things nicer for packaging.

Yes — this PR mainly addressed the mlir-tblgen issue that was blocking #391942（and in the process also made Flang 21 available）. I had assumed #391942 was stale, but I’m happy to help move it forward as well.
