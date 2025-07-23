From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcamera: fix regression due to library paths change
Date: Wed, 23 Jul 2025 21:24:10 +0000
Message-ID: <427606.c3110214461@nixpkgs.nixlore.dev>
In-Reply-To: <427606@nixpkgs.nixlore.dev>
References: <427606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427606#issuecomment-3110214461
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There will be also fix on libcamera side, as the lack of signature should not cause segfault:
https://bugs.libcamera.org/show_bug.cgi?id=276
https://patchwork.libcamera.org/patch/23900/

It can wait untill the full release thought, as the source of bug on NixOS is fixed by this PR.
