From: "PRESFIL" <PRESFIL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] throne: 1.0.13 -> 1.1.2
Date: Sun, 29 Mar 2026 12:49:40 +0000
Message-ID: <489883.c4150099120@nixpkgs.nixlore.dev>
In-Reply-To: <489883@nixpkgs.nixlore.dev>
References: <489883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489883#issuecomment-4150099120
X-GitHub-Login: PRESFIL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`polkit` (`core-also-check-capabilities.patch`) prompt still appears only on unsetting checkbox, may be the `polkit` popup patch doesn't work for setting checkbox.

UPD: Or the error in `nixos-disable-setuid-request.patch` - i.e. there is another place in the `throne` GUI where root-permission will be requested. I get a popup asking for permissions when `programs.throne.tunMode.setuid = false`.

If `programs.throne.tunMode.setuid = true` - popup doesn't appears.
