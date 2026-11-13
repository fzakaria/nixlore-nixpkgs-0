From: "DrymarchonShaun" <DrymarchonShaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] millennium: 3.6.2 -> 3.6.3
Date: Fri, 13 Nov 2026 23:38:59 +0000
Message-ID: <587879.c6867708809@nixpkgs.nixlore.dev>
In-Reply-To: <587879@nixpkgs.nixlore.dev>
References: <587879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587879#issuecomment-6867708809
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can it be fixed on aarch64?

Actually now that I think about it does steam actually support aarch64? I should probably add `meta.platforms` back and set it to `x86_64-linux` intstead of `i686-linux` like it was before, yeah?
