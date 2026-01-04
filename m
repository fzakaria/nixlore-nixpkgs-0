From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plex: fails after installing libva
Date: Sun, 04 Jan 2026 04:48:58 +0000
Message-ID: <468070.c3707648558@nixpkgs.nixlore.dev>
In-Reply-To: <468070@nixpkgs.nixlore.dev>
References: <468070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468070#issuecomment-3707648558
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libva is not a driver that should be put into that option. You must find the correct driver for your hardware and add it to the option. For example the other two packages are valid options. 

> OS is still on 25.05 but plex and libva are both on 25.11.

Don't do that. Especially with hardware acceleration it is very important that all things fit together and don't have major library differences.
