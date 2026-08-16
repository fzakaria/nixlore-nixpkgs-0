From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: 26.2.0 can hard-hang Intel iGPUs (i915) with certain apps (e.g. firefox, WezTerm)
Date: Sun, 16 Aug 2026 14:40:09 +0000
Message-ID: <553285.c5307973503@nixpkgs.nixlore.dev>
In-Reply-To: <553285@nixpkgs.nixlore.dev>
References: <553285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553285#issuecomment-5307973503
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can also reproduce this issue using [chatgpt linux](https://github.com/NixOS/nixpkgs/pull/551713)

System info
 - Mesa 26.2.0
 - Intel Arc Graphics @ 2.35 GHz [Integrated]
 - Intel(R) Core(TM) Ultra 9 185H
 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.6-cachyos-lto, NixOS, 26.11 (Zokor), 26.11.20260810.2fcb964`
