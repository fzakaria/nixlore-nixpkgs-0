From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where should DLLs be installed?
Date: Tue, 19 Aug 2025 15:29:40 +0000
Message-ID: <431820.c3201233167@nixpkgs.nixlore.dev>
In-Reply-To: <431820@nixpkgs.nixlore.dev>
References: <431820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431820#issuecomment-3201233167
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, Windows isn't just about C/C++, and in any event, there is no reason Binutils/LLVM/whatever couldn't pick up the tricks that Free Pascal/Delphi and Rustc have been doing.

Even if it is rare, as long as it is possible for inspecting DLLs at build time to be a thing, I think that does tip the scales back here.

(I will say, on the flip side, I've long wanted us to be able to change private definitions (not public interfaces) of arbitrary packages, and not have it be a mass rebuild. Import libraries, linker scripts, and other such things are essential for this to work. But this is further offer.)
