From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plover_5: 5.0.0.dev2 -> 5.3.0, fix darwin build
Date: Thu, 07 May 2026 08:16:53 +0000
Message-ID: <514946.c4395379074@nixpkgs.nixlore.dev>
In-Reply-To: <514946@nixpkgs.nixlore.dev>
References: <514946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514946#issuecomment-4395379074
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've never known that to be standard but okay. Do you have any feedback on the PR?

EDIT: after checking my system config, seems I had figured out the uinput problem in the past (the first line provides RW access to the `uinput` group via udev rules):

```nix
  hardware.uinput.enable = true;
  users.users.MYUSER.extraGroups = [ "uinput" ];
```
