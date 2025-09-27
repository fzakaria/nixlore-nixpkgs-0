From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where should DLLs be installed?
Date: Sat, 27 Sep 2025 22:44:12 +0000
Message-ID: <431820.c3342092176@nixpkgs.nixlore.dev>
In-Reply-To: <431820@nixpkgs.nixlore.dev>
References: <431820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431820#issuecomment-3342092176
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like it to be about all windows packages, eventually. Cygwin, since it is trying to make a Unix setup, might want to look more like Nix on Unix, but MinGW is is "trying" to make native artifacts, as I understand it.

(e.g. if GCC could have done the Windows C++ ABI back in the 1990s when DJGPP was made or whatever, I think they would have gone with that rather than sys v. Arguably the LLVM MSVC support is doing what MinGW intended all along --- native windows development with free software tools, with minimal deviations --- more than MinGW itself.)
