From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cosmic: system76-scheduler pulls Clang/LLVM into system closure
Date: Tue, 22 Sep 2026 09:08:21 +0000
Message-ID: <565333.c5773923085@nixpkgs.nixlore.dev>
In-Reply-To: <565333@nixpkgs.nixlore.dev>
References: <565333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565333#issuecomment-5773923085
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just read about [BPF CO-RE](https://nakryiko.com/posts/bpf-portability-and-co-re/); might be worth looking into whether the CO-RE version of `execsnoop` could be used here, since it presumably would avoid pulling the Clang/LLVM toolchain into the runtime closure.
