From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnetCorePackages: add riscv64-linux support
Date: Tue, 01 Sep 2026 14:39:10 +0000
Message-ID: <557475.c5495654945@nixpkgs.nixlore.dev>
In-Reply-To: <557475@nixpkgs.nixlore.dev>
References: <557475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557475#issuecomment-5495654945
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I appreciate it, but I can't. (1) They are not the same store paths because I'm cross compiling, (2) I'd have to switch to native/binfmt which I'm not interested in doing for my builder, (3) for lots of policy/project reasons, I shouldn't even be touching your prebuilt dotnet binaries, and (4) to even get cache hits I'd have to make sure I'm on your exact revs, and I'm pretty sure I carry other patches in the build graph.

I have some travel this weekend, if you haven't fixed it, I'll see if I can figure it out.
