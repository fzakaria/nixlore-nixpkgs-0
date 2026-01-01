From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nautilus: artifacts and crash after update to mesa 25.3.0, also affects other GTK4 applications
Date: Thu, 01 Jan 2026 21:52:57 +0000
Message-ID: <463220.c3704144033@nixpkgs.nixlore.dev>
In-Reply-To: <463220@nixpkgs.nixlore.dev>
References: <463220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463220#issuecomment-3704144033
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still experiencing this issue. It affects both my terminal (tym) and some gtk apps like pcmanfm and lxappearance, while others like bottles, helvum, and pwvucontrol are fine. What I could tell (based on package definitions), is that the problematic programs are built with gtk3 while the gtk4 ones are fine. Is there a solution that also fixes gtk3 programs?

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 25.11 (Xantusia), 25.11.20251229.89dbf01`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/rv4z0vd7v0pkadinxd1c1xmd4b850ldr-source`
