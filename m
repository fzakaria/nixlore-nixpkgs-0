From: "peterwaller-arm" <peterwaller-arm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: build libLLVM with LTO by default (GCC fat-LTO)
Date: Mon, 24 Aug 2026 15:04:02 +0000
Message-ID: <532479.c5397134125@nixpkgs.nixlore.dev>
In-Reply-To: <532479@nixpkgs.nixlore.dev>
References: <532479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532479#issuecomment-5397134125
X-GitHub-Login: peterwaller-arm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> every percent compile time opimization in the compiler will add up the CPU weeks downstream. Adding a few mb is worth any time savings in my opinion.

I appreciate that but would like to see it spelled out as well as we can so we know what we're getting ourselves in for, and to ask the question of whether it might be possible to avoid any unexpected regressions in this area.
