From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_displaycal:_3.9.17_=E2=86=92_3.9.18?=
Date: Sun, 12 Jul 2026 14:13:15 +0000
Message-ID: <540755.c4951488080@nixpkgs.nixlore.dev>
In-Reply-To: <540755@nixpkgs.nixlore.dev>
References: <540755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540755#issuecomment-4951488080
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not too fond of the potential for silent failures with this sed script. Would `substituteInPlace --replace-fail "[project.gui-scripts]" "[_project.gui-scripts]"` perhaps work?
