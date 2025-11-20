From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/beesd: service start fails with: `line 18: realpath: command not found`
Date: Thu, 20 Nov 2025 20:07:40 +0000
Message-ID: <463320.c3559832214@nixpkgs.nixlore.dev>
In-Reply-To: <463320@nixpkgs.nixlore.dev>
References: <463320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463320#issuecomment-3559832214
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No drop-in is super weird, that would mean it's using the package-defined systemd unit, hence why `/sbin/beesd` is getting used instead of what the NixOS module sets up. I wonder why that's happening..
