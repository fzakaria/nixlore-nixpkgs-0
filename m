From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mstpd: 0.0.8 -> 0.1.0 (fixes nixosTests.containers-restart_networking)
Date: Fri, 30 Jan 2026 16:31:50 +0000
Message-ID: <476636.c3824615959@nixpkgs.nixlore.dev>
In-Reply-To: <476636@nixpkgs.nixlore.dev>
References: <476636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476636#issuecomment-3824615959
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe we do, but I think we should get it from here [...]

Hmm, but that can't work, can it? 🤔 -- it seems the kernel is hard-coded to look at `/sbin`:

https://github.com/torvalds/linux/blob/928990631327cf00a9195e30fa22f7ae5f8d7e67/net/bridge/br_private.h#L51
