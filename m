From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-headless: disable cuda-llvm support on Darwin
Date: Thu, 02 Jul 2026 14:29:23 +0000
Message-ID: <531960.c4866853675@nixpkgs.nixlore.dev>
In-Reply-To: <531960@nixpkgs.nixlore.dev>
References: <531960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531960#issuecomment-4866853675
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd like to know why we're building with an unwrapped clang? That sounds wrong.

Because it's retargeted for freestanding nvidia targets. Using the wrapped clang is also wrong.
