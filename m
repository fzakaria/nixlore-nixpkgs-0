From: "chrjabs" <chrjabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: 2025.20260202 -> 2025-final
Date: Tue, 10 Mar 2026 12:51:03 +0000
Message-ID: <495954.r3922153630@nixpkgs.nixlore.dev>
In-Reply-To: <495954@nixpkgs.nixlore.dev>
References: <495954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495954#pullrequestreview-3922153630
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks mostly good. In order to run the tests, I had to rebase this on master (due to too many rebuilds on staging). After that, I get a build error for `asymptote` (on `x86_64-linux`).
Could you look into fixing that?

```
       > make[1]: Entering directory '/build/asymptote-3.09/doc'
       > pdflatex asy-latex.dtx
       > /nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/bash: line 1: pdflatex: command not found
       > make[1]: *** [Makefile:20: asy-latex.pdf] Error 127
       > make[1]: Leaving directory '/build/asymptote-3.09/doc'
       > make: *** [Makefile:184: sty] Error 2
```
