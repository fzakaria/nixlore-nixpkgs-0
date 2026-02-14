From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isabelle: don't use `/tmp` as a temp directory
Date: Sat, 14 Feb 2026 08:49:09 +0000
Message-ID: <490281.c3901465374@nixpkgs.nixlore.dev>
In-Reply-To: <490281@nixpkgs.nixlore.dev>
References: <490281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490281#issuecomment-3901465374
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > As a side note, what `nixpkgs-review` version are you using to build both `aarch64-darwin` and `x86_64-linux` at the same time? How does that work? Do you just run it on macOS and then cross compile the linux version or something? I'm curious.
> 
> x86-64-_darwin_, not x86_64-linux. So it can just run things "natively" through Rosetta. You can do that via. remote builders though, I used to do `nixpkgs-review --systems "aarch64-darwin x86_64-darwin aarch64-linux"` to test Linux with a VM I had running in the background, but eventually I got sick of the VM taking up RAM all the time.

Ah, oops, that's my mistake. But thank you! This will definitely help, though I reckon I'll avoid the vm on my poor little m2 macbook air...
