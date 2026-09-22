From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fooyin: 0.12.6 -> 0.13.1
Date: Tue, 22 Sep 2026 13:03:08 +0000
Message-ID: <565675.r5277904838@nixpkgs.nixlore.dev>
In-Reply-To: <565675@nixpkgs.nixlore.dev>
References: <565675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565675#pullrequestreview-5277904838
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks good. I had to remove my `libvgm` & `vgmstream` plugins from `~/.local/lib/fooyin/plugins`, otherwise it had segfaults. Probably old versions.
