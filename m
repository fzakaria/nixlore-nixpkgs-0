From: "thomX75" <thomX75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsuae-launcher: 3.1.70 -> 3.2.35
Date: Sun, 22 Nov 2026 07:53:33 +0000
Message-ID: <591446.c7076183324@nixpkgs.nixlore.dev>
In-Reply-To: <591446@nixpkgs.nixlore.dev>
References: <591446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591446#issuecomment-7076183324
X-GitHub-Login: thomX75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The x86_64-linux failure in the earlier nixpkgs-review report was caused by
fsuae not building with GCC 16. That is fixed on master now (#591527, merged).
Built here on top of current master (29a3254ff): the launcher builds, starts
and emulation works. Could the review be re-run when you have a moment?
