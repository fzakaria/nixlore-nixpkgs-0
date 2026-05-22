From: "Gonza-Heyu" <Gonza-Heyu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmake: SIGILL on x86_64
Date: Fri, 22 May 2026 16:31:39 +0000
Message-ID: <520396.c4520632368@nixpkgs.nixlore.dev>
In-Reply-To: <520396@nixpkgs.nixlore.dev>
References: <520396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520396#issuecomment-4520632368
X-GitHub-Login: Gonza-Heyu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, that's exactly the issue. NixOS is supposed to support all x86-64 CPUs, but some packages indiscriminately build with e.g. AVX enabled.

Well, cut them some slack, there's a lot of work done to keep pkgs to date by ppl that also have their own work to do, missing a flag here and there can happen. Look at Daniels attempt to reproduce, this kind of issue is hard to notice unless you work with legacy hardware frequently.
