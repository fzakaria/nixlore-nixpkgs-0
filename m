From: "oskardotglobal" <oskardotglobal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] nextcloud-notify_push: 1.1.0 -> 1.2.0
Date: Wed, 01 Oct 2025 15:34:08 +0000
Message-ID: <447762.c3356994320@nixpkgs.nixlore.dev>
In-Reply-To: <447762@nixpkgs.nixlore.dev>
References: <447762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447762#issuecomment-3356994320
X-GitHub-Login: oskardotglobal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrading to NC 31 can break notify_push because the 1.2.0 app is not backwards-compatible. I've confirmed this builds and works as intended on two x86_64-linux systems, with the NixOS module.
