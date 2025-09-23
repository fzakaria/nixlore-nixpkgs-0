From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "qemu: disable debug info on aarch64-linux"
Date: Tue, 23 Sep 2025 16:16:35 +0000
Message-ID: <443557.c3324703629@nixpkgs.nixlore.dev>
In-Reply-To: <443557@nixpkgs.nixlore.dev>
References: <443557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443557#issuecomment-3324703629
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just built again.  This time, I got a 1.1G debug output, and a 730M NAR.

I find myself debugging QEMU quite a lot, and certainly I don't think there's any remaining reason to vary the presence of debug info by platform, when QEMU has so much platform-specific code.
