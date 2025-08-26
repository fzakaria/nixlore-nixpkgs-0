From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/config/zram: `zramSwap.memoryMax` accepts value max at 50% of memory
Date: Tue, 26 Aug 2025 20:39:33 +0000
Message-ID: <435031.c3225662069@nixpkgs.nixlore.dev>
In-Reply-To: <435031@nixpkgs.nixlore.dev>
References: <435031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435031#issuecomment-3225662069
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the description in https://github.com/NixOS/nixpkgs/pull/437262, but I don't think we can do anything about the int range, since we don't have a bigint type in nix?
