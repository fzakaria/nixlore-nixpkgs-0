From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-rebuild-ng: don't reexec when target system and host system don't match
Date: Tue, 06 Oct 2026 12:42:53 +0000
Message-ID: <570837.c6016503642@nixpkgs.nixlore.dev>
In-Reply-To: <570837@nixpkgs.nixlore.dev>
References: <570837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570837#issuecomment-6016503642
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still think this failure mode is strange because it means for some reason `nixos-rebuild-ng` failed to cross-compile? Can you give more details how you're cross-compiling your configuration?
