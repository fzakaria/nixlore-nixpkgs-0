From: "zackw" <zackw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: add enableHostPie option; use it for stdenv bootstrap-tools
Date: Fri, 03 Jul 2026 14:37:11 +0000
Message-ID: <514892.c4877316609@nixpkgs.nixlore.dev>
In-Reply-To: <514892@nixpkgs.nixlore.dev>
References: <514892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514892#issuecomment-4877316609
X-GitHub-Login: zackw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a long-term goal, I would really like to see NixOS guarantee to build _all_ executables as PIE, both for the enhanced ASLR effect, and because I would like to be able to push `mmap_min_addr` much higher -- all the way to 232, to trap pointer truncation bugs.
