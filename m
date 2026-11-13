From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorrent-rasterbar-2_1_x: build dependencies with a newer C standard
Date: Fri, 13 Nov 2026 20:13:26 +0000
Message-ID: <587301.c6863737487@nixpkgs.nixlore.dev>
In-Reply-To: <587301@nixpkgs.nixlore.dev>
References: <587301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587301#issuecomment-6863737487
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A problem with prePatch is that it is more prone to break the patches listed in `patches` and make them fail to apply.
