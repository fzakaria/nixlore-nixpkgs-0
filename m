From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmpc: 1.3.1 -> 1.4.0
Date: Fri, 17 Apr 2026 13:24:04 +0000
Message-ID: <504502.c4268336705@nixpkgs.nixlore.dev>
In-Reply-To: <504502@nixpkgs.nixlore.dev>
References: <504502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504502#issuecomment-4268336705
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, that explains everything: it could be that `-1` is interpreted as `-(1+0*i)=-1-0*i` in GNOME Calculator...
