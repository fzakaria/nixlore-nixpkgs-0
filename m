From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/phpfpm: more aggressive hardening
Date: Sun, 22 Nov 2026 23:43:16 +0000
Message-ID: <591856.c7087783397@nixpkgs.nixlore.dev>
In-Reply-To: <591856@nixpkgs.nixlore.dev>
References: <591856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591856#issuecomment-7087783397
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt done.

Sadly I don't see a way around CAP_DAC_OVERRIDE for Nextcloud, but IMHO the culprit is that the model of phpfpm is broken and we should make it rootless after all.
