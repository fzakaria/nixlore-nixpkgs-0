From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zbar
Date: Thu, 06 Nov 2025 05:09:30 +0000
Message-ID: <456461.c3495096602@nixpkgs.nixlore.dev>
In-Reply-To: <456461@nixpkgs.nixlore.dev>
References: <456461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456461#issuecomment-3495096602
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

valgrind doesn't really work on apple silicon :(. Throwing it in `lldb` is telling me it's `EXC_BAD_ACCESS` in `_zbar_scan_image`. I'm attempting to build a debug version now to better track it down
