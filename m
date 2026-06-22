From: "lonyelon" <lonyelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca-slicer: fix missing preview
Date: Mon, 22 Jun 2026 20:49:53 +0000
Message-ID: <531346.c4772918845@nixpkgs.nixlore.dev>
In-Reply-To: <531346@nixpkgs.nixlore.dev>
References: <531346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531346#issuecomment-4772918845
X-GitHub-Login: lonyelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, the reason was because v2.4.0 was not out yet. I agree we should just update to it.
> 
> Even if this does not get merged, great work @iynaix.

Working on a NVIDIA RTX 5060 ti card:
```sh
[pts/0:412][sergio@icebear:~]$ orca-slicer
[2026-06-22 20:56:49.807004] [0x0000791552646b00] [warning] Wayland detected but wxWidgets has no EGL support (wxHAS_EGL is OFF). Forcing X11 backend.
...
```
