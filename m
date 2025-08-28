From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: make RuntimeDirectory instanced
Date: Thu, 28 Aug 2025 15:47:32 +0000
Message-ID: <436857.c3234041575@nixpkgs.nixlore.dev>
In-Reply-To: <436857@nixpkgs.nixlore.dev>
References: <436857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436857#issuecomment-3234041575
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay, turns out there's a systemd option for preserving `RuntimeDirectory` on restart, LOL. So we can leave the defaults exactly as is and touch nothing, only enable this option so that restarts don't screw up other instances.
> 
> Let me know if it looks good.

This was suggested here https://github.com/NixOS/nixpkgs/pull/407068 by @alyssais:

- https://github.com/NixOS/nixpkgs/pull/407068#issuecomment-2881177224
- https://github.com/NixOS/nixpkgs/pull/407068#issuecomment-2881200945
