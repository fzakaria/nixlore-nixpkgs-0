From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reapply "nixos/nixpkgs.config: make use of the module defined in config.nix"
Date: Sun, 10 May 2026 20:30:58 +0000
Message-ID: <517762.c4416276589@nixpkgs.nixlore.dev>
In-Reply-To: <517762@nixpkgs.nixlore.dev>
References: <517762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517762#issuecomment-4416276589
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We *really* should document how to check if you’re breaking channel eval at the very least, because this series of events (apply, revert, re-apply with a fix, re-revert) is really, really silly, and should not happen. 😓
