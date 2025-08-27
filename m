From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zram: minor fixup
Date: Wed, 27 Aug 2025 04:06:07 +0000
Message-ID: <437262.c3226667308@nixpkgs.nixlore.dev>
In-Reply-To: <437262@nixpkgs.nixlore.dev>
References: <437262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437262#issuecomment-3226667308
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue was about `memoryMax` limit and you just want to castrate `memoryPercent`? What is the sense? The big int in the issue was just an example and written from head. I didn't know nix has int limits but the issue not in the limits of ints. I don't think limiting users more is a good idea...
