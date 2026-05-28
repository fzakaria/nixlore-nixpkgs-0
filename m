From: "ipetkov" <ipetkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "systemd: drop 0001-Start-device-units-for-uninitialised-encrypted-devic.patch"
Date: Thu, 28 May 2026 07:15:43 +0000
Message-ID: <525118.c4561630050@nixpkgs.nixlore.dev>
In-Reply-To: <525118@nixpkgs.nixlore.dev>
References: <525118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525118#issuecomment-4561630050
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is adding the udev rules in `services.udev.extraRules` not enough to address this use case?

Maybe? Hadn't had a chance to try it out yet, not an expert in udev or systemd, just came across the patch as part of a bisect to figure out what caused the breakage.

Are you suggesting I add this to my own configs or make this a default setting for everyone?
