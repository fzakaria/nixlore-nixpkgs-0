From: "skyethepinkcat" <skyethepinkcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inetutils: build failure
Date: Wed, 11 Feb 2026 21:07:55 +0000
Message-ID: <488689.c3887233941@nixpkgs.nixlore.dev>
In-Reply-To: <488689@nixpkgs.nixlore.dev>
References: <488689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488689#issuecomment-3887233941
X-GitHub-Login: skyethepinkcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did some looking into the root error. There's an [email chain](https://lists.gnu.org/r/bug-gnulib/2025-06/msg00327.html) about this, the basic details are that the warning will continue to appear when using clang as a compiler and gnulib won't be fixing it upstream. Perhaps a patch should be made or the errors should be ignored?
