From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dotnetCorePackages.dotnet_10.vmr
Date: Thu, 07 Aug 2025 18:05:59 +0000
Message-ID: <431811.c3165222971@nixpkgs.nixlore.dev>
In-Reply-To: <431811@nixpkgs.nixlore.dev>
References: <431811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431811#issuecomment-3165222971
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cc: @michaelhthomas @meenzen since you were both able to repro this.

@michaelhthomas thanks for the core dumps.  I can tell that it's crashing in `libclrjit.so`, but not more than that without symbols.  I'm going to take a look at adding a debug output to vmr.
