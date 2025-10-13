From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby_{3_3,3_4}: backport patches for GCC 15 and LLVM 21
Date: Mon, 13 Oct 2025 07:02:00 +0000
Message-ID: <451386.c3396112143@nixpkgs.nixlore.dev>
In-Reply-To: <451386@nixpkgs.nixlore.dev>
References: <451386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451386#issuecomment-3396112143
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Rebuild: linux 15596, darwin 9251

🤔  a little bigger than anticipated (~50k together) and by looking at the counts, most of that must be outside `rubyPackages*` (Hydra shows less than 9k of those summed over all 4 platforms).

Let me try to reduce -linux, as that doesn't seem urgent.
