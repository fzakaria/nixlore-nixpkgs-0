From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kmscon: 9.3.2 -> 9.3.3
Date: Thu, 26 Mar 2026 18:13:06 +0000
Message-ID: <503780.c4137170703@nixpkgs.nixlore.dev>
In-Reply-To: <503780@nixpkgs.nixlore.dev>
References: <503780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503780#issuecomment-4137170703
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ~~Maybe we need to add some new dependencies.~~
> Looks good—Meson found Freetype—but I’m puzzled as to how it’s being introduced.

Probably propagated from one of the existing deps. Might be better to add it explicitly indeed.
