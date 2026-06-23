From: "xvladqt" <xvladqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openblas
Date: Tue, 23 Jun 2026 20:28:58 +0000
Message-ID: <534670.c4783185332@nixpkgs.nixlore.dev>
In-Reply-To: <534670@nixpkgs.nixlore.dev>
References: <534670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534670#issuecomment-4783185332
X-GitHub-Login: xvladqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> disable running the test for openblas.
```
      (final: prev: {
        openblas =
          if prev.stdenv.hostPlatform.system == "i686-linux"
          then prev.openblas.overrideAttrs (_: {doCheck = false;})
          else prev.openblas;
      })
```
I locally do this via overlay
