From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: make RuntimeDirectory instanced
Date: Thu, 28 Aug 2025 15:54:17 +0000
Message-ID: <436857.c3234062682@nixpkgs.nixlore.dev>
In-Reply-To: <436857@nixpkgs.nixlore.dev>
References: <436857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436857#issuecomment-3234062682
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay, turns out there's a systemd option for preserving `RuntimeDirectory` on restart, LOL. So we can leave the defaults exactly as is and touch nothing, only enable this option so that restarts don't screw up other instances.

This still seems very fragile to me… it seemed pretty clear when I looked into it that systemd does not expect multiple services to be sharing a RuntimeDirectory.
