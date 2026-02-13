From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: use yad instead of zenity to reduce closure size
Date: Fri, 13 Feb 2026 19:48:07 +0000
Message-ID: <489428.c3899111630@nixpkgs.nixlore.dev>
In-Reply-To: <489428@nixpkgs.nixlore.dev>
References: <489428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489428#issuecomment-3899111630
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

while `yad.meta.homepage` on [sourceforge](https://sourceforge.net/projects/yad-dialog/) is concerningly old, the actual upstream seems to be https://github.com/v1cont/yad and it is actually maintained.

* https://github.com/NixOS/nixpkgs/pull/490201

Still, i agree adding more reliance on gtk3 is a step backward. I'd rather not...
