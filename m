From: "justinkb" <justinkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313Packages.torchWithRocm / rocmPackages.miopen: ROCm training fails with MIOpen SQLite schema mismatch ("table config has no column named mode")
Date: Tue, 07 Apr 2026 21:50:44 +0000
Message-ID: <498893.c4202412249@nixpkgs.nixlore.dev>
In-Reply-To: <498893@nixpkgs.nixlore.dev>
References: <498893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498893#issuecomment-4202412249
X-GitHub-Login: justinkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > some hiprtcCompileProgram invocations at runtime may require other additions too
> 
> Do you have ways to hit these failures via an `MIOpenDriver` call? It'd be nice if yes as we can add regression tests around them.

Unsure, but I'll investigate tomorrow. Great job on the rocm 6->7 transition btw, can't even imagine how much work that must have been
