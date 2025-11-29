From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd/initrd: warning for satisfying dependencies
Date: Sat, 29 Nov 2025 16:17:17 +0000
Message-ID: <463894.c3591781290@nixpkgs.nixlore.dev>
In-Reply-To: <463894@nixpkgs.nixlore.dev>
References: <463894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463894#issuecomment-3591781290
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

afaict this makes system startup jobs that depend on binaries like the `zfs` binary fail.
