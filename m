From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Sat, 07 Feb 2026 20:16:19 +0000
Message-ID: <445672.c3865233349@nixpkgs.nixlore.dev>
In-Reply-To: <445672@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#issuecomment-3865233349
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > * The second commit contained changes specifically for GHC 9.6 and libiserv. But `iserv-proxy` does not build with or without these changes for GHC 9.6, so I backed these out and put them into a fixup to look at later
>
> Just noted that the upstream iserv-proxy PR now contains https://github.com/stable-haskell/iserv-proxy/pull/1/changes/dc144516464d3b4f4107b1765873473758aae1dc..91ef7ffdeedfb141a4d69dcf9e550abe3e1160c6, which seems to fix something for GHC < 9.7, so it might be worth looking into 9.6 again here.

https://github.com/NixOS/nixpkgs/pull/488080
