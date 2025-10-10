From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fstrim: enable Persistent and RandomizedDelaySec
Date: Fri, 10 Oct 2025 15:12:17 +0000
Message-ID: <448477.c3390695444@nixpkgs.nixlore.dev>
In-Reply-To: <448477@nixpkgs.nixlore.dev>
References: <448477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448477#issuecomment-3390695444
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  If it's not enabled, the service might never/very rarely run in some situations.

This doesn't change my point though: if that's the case, you could still just set `Persistent=yes` on the service and if people don't want it, they can still turn it off.
