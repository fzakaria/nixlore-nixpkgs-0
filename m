From: "hpoussin" <hpoussin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: MinGW cross-compiler with useLLVM = true
Date: Wed, 29 Apr 2026 12:45:17 +0000
Message-ID: <506348.c4343769937@nixpkgs.nixlore.dev>
In-Reply-To: <506348@nixpkgs.nixlore.dev>
References: <506348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506348#issuecomment-4343769937
X-GitHub-Login: hpoussin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My use case is to have a clang cross-compiler (from host to Windows). Maybe I should use another nix-shell invocation ?

@Ericson2314, can you please share the location of the "boostrapping wrapped clang in this `useLLVM` case", already used in FreeBSD bootstrap ?
