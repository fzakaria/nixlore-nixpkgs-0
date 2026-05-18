From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bash: Reset title bar only for interactive shells
Date: Mon, 18 May 2026 20:11:24 +0000
Message-ID: <521688.rc3261800076@nixpkgs.nixlore.dev>
In-Reply-To: <521688.rc3261755800@nixpkgs.nixlore.dev>
References: <521688@nixpkgs.nixlore.dev> <521688.rc3261755800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521688#discussion_r3261800076
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/bash/bash.nix b/nixos/modules/programs/bash/bash.nix
> @@ -116,7 +124,7 @@ in
>            printf '\e]0;\a'

Hm... Interesting... This way it wouldn't break Vagrant, I guess. But still, {non-}interactive separation is sound?
