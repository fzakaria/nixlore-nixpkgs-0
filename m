From: "utopiatopia" <utopiatopia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-editor: 29.4.0 -> 29.6.0
Date: Sat, 03 Jan 2026 22:47:41 +0000
Message-ID: <476678.c3707422192@nixpkgs.nixlore.dev>
In-Reply-To: <476678@nixpkgs.nixlore.dev>
References: <476678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476678#issuecomment-3707422192
X-GitHub-Login: utopiatopia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That’s quite interesting, because I ran into a similar issue when updating to 29.5.0 on aarch64-linux with `withWhisper`. WyattBlue should have fixed it (libggml-blas isn’t included on Linux). I’ll try later on x86_64-linux.

Also, perhaps we should just not enable Whisper support now? FWIK, it’s just a `whisper-cli` wrapper.
