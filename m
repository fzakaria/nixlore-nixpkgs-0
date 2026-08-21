From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Switch Cygwin over to GCC NG
Date: Fri, 21 Aug 2026 18:50:24 +0000
Message-ID: <552087.c5373957303@nixpkgs.nixlore.dev>
In-Reply-To: <552087@nixpkgs.nixlore.dev>
References: <552087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552087#issuecomment-5373957303
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nom-build ./nixpkgs --arg crossSystem '{ config = "aarch64-unknown-linux-musl"; useGccNG = true; }' -A zlib` worked
