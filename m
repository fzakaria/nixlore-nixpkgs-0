From: "ndgigliotti" <ndgigliotti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Tracking:_End=E2=80=90to=E2=80=90end_NixOS_boot_security?=
Date: Thu, 15 Oct 2026 01:15:46 +0000
Message-ID: <549372.c6182117457@nixpkgs.nixlore.dev>
In-Reply-To: <549372@nixpkgs.nixlore.dev>
References: <549372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549372#issuecomment-6182117457
X-GitHub-Login: ndgigliotti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, that makes sense. I'll keep this out of tree and switch once autopen covers local keys.

Regarding Lanzaboote, its own stub is what hangs on this machine, and it can't use the systemd stub today. That's why I went with systemd-stub UKIs. I can report the hang to Lanzaboote but I'm not sure how useful it will be.
