From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Dedup bcachefs filesystems before unlocking
Date: Sat, 13 Sep 2025 21:46:18 +0000
Message-ID: <429126.c3288876192@nixpkgs.nixlore.dev>
In-Reply-To: <429126@nixpkgs.nixlore.dev>
References: <429126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429126#issuecomment-3288876192
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deduping by the device is a reasonable, albeit approximate, proxy for the desirable semantics of deduping by the UUID. The further point I've been making, and continue to make, is that there are additional benefits to doing it the way that systemd-cryptsetup / LUKS do it, and I think we should do that too.
