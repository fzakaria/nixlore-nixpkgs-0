From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: 3.7b -> 3.7c
Date: Sun, 23 Aug 2026 03:54:05 +0000
Message-ID: <554830.c5384089008@nixpkgs.nixlore.dev>
In-Reply-To: <554830@nixpkgs.nixlore.dev>
References: <554830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554830#issuecomment-5384089008
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://raw.githubusercontent.com/tmux/tmux/3.7c/CHANGES
> Build with jemalloc on macOS to avoid what appears to be a bug in calloc

https://hydra.nixos.org/build/342974360/step/1/log
```
configure: 	   macOS calloc(3) appears not to correctly
configure: 	   zero allocations in some circumstances;
configure: 	   to avoid this, configuring with
configure: 	   --enable-jemalloc is recommended. To build
configure: 	   without anyway, use --disable-jemalloc
configure: 
configure: error: must give --enable-jemalloc or --disable-jemalloc
```

https://github.com/NixOS/nixpkgs/pull/555604
