From: "rseichter" <rseichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: incus
Date: Wed, 13 May 2026 09:07:17 +0000
Message-ID: <516070.c4439230440@nixpkgs.nixlore.dev>
In-Reply-To: <516070@nixpkgs.nixlore.dev>
References: <516070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516070#issuecomment-4439230440
X-GitHub-Login: rseichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have now removed the entry
```
environment.systemPackages = with pkgs; [ incus ];
```
from my configuration, and both client and server are reported as version 6.0.6. I thought the package specification mandatory, and certainly did not expect it to clash with `virtualisation.incus.enable = true;`.
