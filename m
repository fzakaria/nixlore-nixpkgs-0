From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] percona-xtrabackup_{8_4,8_0}: update to fix build with cmake4
Date: Sun, 19 Oct 2025 09:12:43 +0000
Message-ID: <451612.c3419485854@nixpkgs.nixlore.dev>
In-Reply-To: <451612@nixpkgs.nixlore.dev>
References: <451612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451612#issuecomment-3419485854
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64 is an older regression; let's not block fixing x86_64 on that.
