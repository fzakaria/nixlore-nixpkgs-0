From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make the default ld interpreter path work like /usr/bin/env already does
Date: Tue, 17 Mar 2026 00:45:03 +0000
Message-ID: <490000.c4071576710@nixpkgs.nixlore.dev>
In-Reply-To: <490000@nixpkgs.nixlore.dev>
References: <490000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490000#issuecomment-4071576710
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another use case that currently does not work on NixOS, but would work after doing what this issue proposes, is ability to build a compiler from source, and have it work without patches.

Look at the hoops I had to go through to participate in this issue: https://github.com/llvm/llvm-project/issues/186922#issuecomment-4071533944

NixOS users should be able to build compilers from source, and then those compilers should work, without NixOS specific patches.
