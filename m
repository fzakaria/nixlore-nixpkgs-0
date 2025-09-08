From: "gammieduncan" <gammieduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: setting NIX_DEBUG breaks RUNPATH of resulting binaries
Date: Mon, 08 Sep 2025 01:34:51 +0000
Message-ID: <434096.c3264292321@nixpkgs.nixlore.dev>
In-Reply-To: <434096@nixpkgs.nixlore.dev>
References: <434096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434096#issuecomment-3264292321
X-GitHub-Login: gammieduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chatted with @ConnorBaker earlier, and I can take this bug. The basic plan is that I'll reproduce the issue with/without NIX_DEBUG, pinpoint what setup hook drops the RUNPATH, and patch it. I’ll include a tiny non-CUDA repro and a regression test in the PR. Connor, if you can share the exact RPATH_CHANGE snippet from your generated cmake_install.cmake plus your CMake version/generator, that’ll probably speed this up.
