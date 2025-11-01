From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314: build with JIT support
Date: Sat, 01 Nov 2025 15:50:38 +0000
Message-ID: <446749.c3476475945@nixpkgs.nixlore.dev>
In-Reply-To: <446749@nixpkgs.nixlore.dev>
References: <446749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446749#issuecomment-3476475945
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How can I trigger the infinite recursion problem? This will help me iterate on that.

My best guess would be to create an explicit noJIT variant and override all python's dependencies to use that instead of the nixpkgs default.
