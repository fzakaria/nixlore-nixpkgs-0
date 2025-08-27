From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/weblate: local ssh wrapper points to store path of ssh binary
Date: Wed, 27 Aug 2025 08:31:18 +0000
Message-ID: <437065.c3227286512@nixpkgs.nixlore.dev>
In-Reply-To: <437065@nixpkgs.nixlore.dev>
References: <437065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437065#issuecomment-3227286512
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, makes sense. So I guess just statically patching it to `/run/current-system/sw/bin/ssh` would help?
