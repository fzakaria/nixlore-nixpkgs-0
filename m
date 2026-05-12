From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: enable tlsdesc on i686, x86_64 linux
Date: Tue, 12 May 2026 21:20:45 +0000
Message-ID: <518519.c4434941607@nixpkgs.nixlore.dev>
In-Reply-To: <518519@nixpkgs.nixlore.dev>
References: <518519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518519#issuecomment-4434941607
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok found a bug in elflint on `i686-linux` and yeeted a patch upstream: https://sourceware.org/pipermail/elfutils-devel/2026q2/009267.html
We can vendor it for now.
