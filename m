From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: defer boot file garbage collection
Date: Fri, 26 Jun 2026 10:42:43 +0000
Message-ID: <531008.r4578786699@nixpkgs.nixlore.dev>
In-Reply-To: <531008@nixpkgs.nixlore.dev>
References: <531008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531008#pullrequestreview-4578786699
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This was done deliberately to ensure that we don't run out of space on the ESP while writing the new boot entries. 

Just swapping the order is trading one issue for another, so I think we need to find a better solution here.
