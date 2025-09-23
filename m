From: "hukaidong" <hukaidong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: 1.5.11 -> 1.6.42
Date: Tue, 23 Sep 2025 17:54:06 +0000
Message-ID: <445315.c3325005749@nixpkgs.nixlore.dev>
In-Reply-To: <445315@nixpkgs.nixlore.dev>
References: <445315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445315#issuecomment-3325005749
X-GitHub-Login: hukaidong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW I tried this on NixOS just now, but updated to `1.6.35` and it is unable to start:
> 
> ```
> ╰─$ cursor
> Could not start dynamically linked executable: /home/jaen/.local/share/cursor-agent/versions/2025.09.18-7ae6800/node
> NixOS cannot run dynamically linked executables intended for generic
> linux environments out of the box. For more information, see:
> https://nix.dev/permalink/stub-ld
> ```
> 
> Just using the AppImage directly has no such problems. If this version works properly on NixOS then I don't think that should block this PR, it's more of a FYI about a potential problem in future.

This patch upgrades it to 1.6.42 already, It works well at least on fhs package version. Please give it a try and see. I think linking issue is because you are using a imperical cursor-agent, which should be changed to a nix managed one. You could try install it with https://github.com/numtide/nix-ai-tools and see if that works.
