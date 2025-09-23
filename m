From: "jaen" <jaen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: 1.5.11 -> 1.6.42
Date: Tue, 23 Sep 2025 11:10:26 +0000
Message-ID: <445315.c3323540729@nixpkgs.nixlore.dev>
In-Reply-To: <445315@nixpkgs.nixlore.dev>
References: <445315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445315#issuecomment-3323540729
X-GitHub-Login: jaen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I tried this on NixOS just now, but updated to `1.6.35` and it is unable to start:
```
╰─$ cursor
Could not start dynamically linked executable: /home/jaen/.local/share/cursor-agent/versions/2025.09.18-7ae6800/node
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
```
Just using the AppImage directly has no such problems. If this version works properly on NixOS then I don't think that should block this PR, it's more of a FYI about a potential problem in future.
