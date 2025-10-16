From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2_ieee1275: init at 2.12
Date: Thu, 16 Oct 2025 11:35:23 +0000
Message-ID: <442701.c3410445841@nixpkgs.nixlore.dev>
In-Reply-To: <442701@nixpkgs.nixlore.dev>
References: <442701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442701#issuecomment-3410445841
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With a hack to the installer image generation, this version of GRUB 2 can boot on hardware: https://tech.lgbt/@Puna/115323957077318335

Caveat: My hardware is finnicky when it comes to USB booting, I only managed to load the GRUB from the installer by issuing a `configfile` command in the already-installer GRUB. Maybe I'll try burning a disc some time to test this properly...

Still need to try actually setting up & updating GRUB on a disk via our module infrastructure, haven't had the guts to try and install to a disk yet.
