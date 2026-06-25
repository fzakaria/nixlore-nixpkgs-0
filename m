From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] nixos/apparmor: fix lsm loading order
Date: Thu, 25 Jun 2026 21:57:43 +0000
Message-ID: <535329.c4804507461@nixpkgs.nixlore.dev>
In-Reply-To: <535329@nixpkgs.nixlore.dev>
References: <535329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535329#issuecomment-4804507461
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this breaks existing Incus functionality, even if not frequently used, I'd argue against backporting. It's not clear to me from the original PR when problems were introduced, but I'd generally not want to change behavior on the stable release unless it's actively fixing users or is new capability.
