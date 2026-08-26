From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/account-utils: Error message displayed on login
Date: Wed, 26 Aug 2026 01:18:43 +0000
Message-ID: <554085.c5419253857@nixpkgs.nixlore.dev>
In-Reply-To: <554085@nixpkgs.nixlore.dev>
References: <554085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554085#issuecomment-5419253857
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LordGrimmauld were you able to reproduce this with the VM configuration? I could simplify it while still demonstrating the bug; I just want to ensure it’s not a NixOS-specific bug before I try to report it upstream.

{
  services.homed.enable = true;
  services.nscd.enable = true;
  security.account-utils.enable = true;
  security.pam.services.login.enableGnomeKeyring = true;
}
