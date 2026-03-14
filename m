From: "Drazape" <Drazape@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/fileSystems: Populates fstab instead of mount units
Date: Sat, 14 Mar 2026 17:17:02 +0000
Message-ID: <499807.c4060917787@nixpkgs.nixlore.dev>
In-Reply-To: <499807@nixpkgs.nixlore.dev>
References: <499807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499807#issuecomment-4060917787
X-GitHub-Login: Drazape
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A point for fstab is that it's init-agnostic.

But NixOS uses systemd for now, so not sure how keeping compatibility with other init systems is useful.
