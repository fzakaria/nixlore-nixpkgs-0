From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `i686-linux.ispc`
Date: Thu, 25 Jun 2026 12:59:15 +0000
Message-ID: <535243.c4799478778@nixpkgs.nixlore.dev>
In-Reply-To: <535243@nixpkgs.nixlore.dev>
References: <535243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535243#issuecomment-4799478778
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which nixpkgs hash was this on? 
`nix-build -A pkgsCross.gnu32.ispc` fails for me earlier in the build on master and unstable branches because `pkgsCross.gnu32.tcl` is failing (as is gnu64)
