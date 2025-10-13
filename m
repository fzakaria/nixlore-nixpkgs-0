From: "ramonacat" <ramonacat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: work around bcachefs mount failures
Date: Mon, 13 Oct 2025 06:17:47 +0000
Message-ID: <451444.c3396007906@nixpkgs.nixlore.dev>
In-Reply-To: <451444@nixpkgs.nixlore.dev>
References: <451444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451444#issuecomment-3396007906
X-GitHub-Login: ramonacat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I'm not a fan of this hack, I'm also not entierly convinced that having a list of disks is the way to go, as this would require keeping it in sync with the actual filesystem manually.
I wonder if querying the filesystems for the list of needed devices would be possible 🤔.
