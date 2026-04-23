From: "cromachina" <cromachina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blender 5.1.0: segfault on startup due to LLVM version mismatch (LLVM 19 via OSL + LLVM 21)
Date: Thu, 23 Apr 2026 20:39:39 +0000
Message-ID: <508671.c4307873313@nixpkgs.nixlore.dev>
In-Reply-To: <508671@nixpkgs.nixlore.dev>
References: <508671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508671#issuecomment-4307873313
X-GitHub-Login: cromachina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing this same crash with LLVM mismatches, except only when explicitly running Cycles with my AMD GPU.
This happens in `blender 5.1.1` as well.

[blender.crash.txt](https://github.com/user-attachments/files/27026496/blender.crash.txt)

Notifying maintainers: @amarshall @veprbl

System Info:
 - host os: `Linux 6.19.11-zen1, NixOS, 26.05 (Yarara), 26.05.20260418.b12141e`
 - gpu: `AMD Radeon RX 7900 XTX`
