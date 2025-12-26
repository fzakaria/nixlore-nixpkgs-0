From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bison: disable checks when using LLVM/clang
Date: Fri, 26 Dec 2025 00:36:14 +0000
Message-ID: <474153.c3691857658@nixpkgs.nixlore.dev>
In-Reply-To: <474153@nixpkgs.nixlore.dev>
References: <474153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474153#issuecomment-3691857658
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tested `pkgsLLVM.bison` at HEAD on x86_64-linux (although it seems that nixpkgs-review does not like building it).

Yes, nixpkgs-review tends to break in undefined ways with pkgsLLVM so you'll have to rerun the build a bunch. I threw the build on for aarch64-linux a bit ago so I should have the result soon.
