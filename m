From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nethack: 3.6.7 -> 5.0.0
Date: Sun, 03 May 2026 03:07:54 +0000
Message-ID: <516017.c4365272539@nixpkgs.nixlore.dev>
In-Reply-To: <516017@nixpkgs.nixlore.dev>
References: <516017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516017#issuecomment-4365272539
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the following error when testing nethack-x11:
```
Warning: Cannot convert string "-*-fixed-medium-*-*-*-15-*-*-*-*-*-*-*" to type FontStruct
X Error: code 15 (BadName (named color or font does not exist)), request 45, minor 0, serial 68
Program initialization has failed.
```
I don't know if this is because of my system (NixOS running Wayland) or if this is an issue with our build. @olduser101 could you please see if you can get it running on your system?
