From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zbar
Date: Thu, 06 Nov 2025 05:31:54 +0000
Message-ID: <456461.c3495153011@nixpkgs.nixlore.dev>
In-Reply-To: <456461@nixpkgs.nixlore.dev>
References: <456461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456461#issuecomment-3495153011
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yep managed to build a debug copy and confirmed that the segfault is at https://github.com/mchehab/zbar/blob/bb05ec54eec57f8397cb13fb9161372a281a1219/zbar/img_scanner.c#L964, which lines up with the description in that PR
