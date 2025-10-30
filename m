From: "dennisoderwald" <dennisoderwald@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: incus: package update restarts all instances
Date: Thu, 30 Oct 2025 15:09:42 +0000
Message-ID: <438214.c3468513306@nixpkgs.nixlore.dev>
In-Reply-To: <438214@nixpkgs.nixlore.dev>
References: <438214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438214#issuecomment-3468513306
X-GitHub-Login: dennisoderwald
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just performed a “nix flake update” and all containers from Incus were restarted, but the version remained the same. I suspect that this is related to https://github.com/NixOS/nixpkgs/pull/446389 Is it intentional that all containers are then restarted?
