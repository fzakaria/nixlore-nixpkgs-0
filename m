From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/stage-1: failed to boot system with zfs root
Date: Mon, 01 Dec 2025 02:37:35 +0000
Message-ID: <457782.c3594284154@nixpkgs.nixlore.dev>
In-Reply-To: <457782@nixpkgs.nixlore.dev>
References: <457782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457782#issuecomment-3594284154
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes - the interesting piece that I was adding to this thread was that even though my root has a legacy mountpoint, I still had to add -o zfsutil in order to boot.
