From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "systemd: drop 0001-Start-device-units-for-uninitialised-encrypted-devic.patch"
Date: Thu, 28 May 2026 08:09:22 +0000
Message-ID: <525118.c4561980798@nixpkgs.nixlore.dev>
In-Reply-To: <525118@nixpkgs.nixlore.dev>
References: <525118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525118#issuecomment-4561980798
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this was also at least partially dropped because the actual usecase / implications of the patch were not really documented in / visible from  the commit message.

Is there a reason this is not upstream? If this is generally desirable behaviour, upstream might be receptive to it, and it might make more sense to get it into systemd proper, rather than shipping it only in the NixOS systemd. And if not, upstream might have a suggestion with how to accomplish the same goal differently.
