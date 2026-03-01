From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot/limine: improve module
Date: Sun, 01 Mar 2026 11:42:40 +0000
Message-ID: <494822.c3979806014@nixpkgs.nixlore.dev>
In-Reply-To: <494822@nixpkgs.nixlore.dev>
References: <494822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494822#issuecomment-3979806014
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively - and it's something that I wanted to do for a while now - we remove the UKI builder from the systemd-boot script and use QubesOS's Xen UKI generator, which is maintained out-of-tree and is far more robust than a bash script.
