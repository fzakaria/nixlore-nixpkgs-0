From: "MaddyGuthridge" <MaddyGuthridge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MakeMKV: does not launch with application icon
Date: Wed, 04 Feb 2026 10:48:37 +0000
Message-ID: <481571.c3846702862@nixpkgs.nixlore.dev>
In-Reply-To: <481571@nixpkgs.nixlore.dev>
References: <481571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481571#issuecomment-3846702862
X-GitHub-Login: MaddyGuthridge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the interest of finding an easy fix, I tried creating an alternative desktop entry where I set `
StartupWMClass=makemkv`. Sadly this had no impact. I'll take a look at the `makemkv-oss` part of MakeMKV and see if that does any window management code.
