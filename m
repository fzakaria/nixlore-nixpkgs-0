From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix rust-gdb, rust-gdbgui and rust-lldb on cross compilers
Date: Sat, 06 Sep 2025 19:25:06 +0000
Message-ID: <440482.c3263101680@nixpkgs.nixlore.dev>
In-Reply-To: <440482@nixpkgs.nixlore.dev>
References: <440482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440482#issuecomment-3263101680
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, they use rustc to look up the sysroot.
I saw that we still need some additional symlinks for the gdb scripts to actually work.
But I'm too tired right now to figure it out.
