From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: run pre/post hooks automatically
Date: Tue, 20 Oct 2026 21:47:18 +0000
Message-ID: <570194.c6302339262@nixpkgs.nixlore.dev>
In-Reply-To: <570194@nixpkgs.nixlore.dev>
References: <570194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570194#issuecomment-6302339262
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, or restructure derivation to explicitly reuse only unpack phase from `glibc`. Or add another output to `glibc` and just use the output there.

Okay, I'll stick to `postInstall = "";`. It will probably take me several days to build this test on top of #576327
