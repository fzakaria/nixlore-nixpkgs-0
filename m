From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs_20
Date: Sun, 30 Nov 2025 23:12:21 +0000
Message-ID: <466605.c3593792726@nixpkgs.nixlore.dev>
In-Reply-To: <466605@nixpkgs.nixlore.dev>
References: <466605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466605#issuecomment-3593792726
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I do otherwise use zfs (with utf8only set), I believe my build directories should be on tmpfs? Unless something that makes nix no longer use `/tmp` or `/run` or `/nix/tmp` (which is where it used to put its build stuff in the past)
