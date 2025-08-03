From: "Lillecarl" <Lillecarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Partially revert "nixos/kernel: Allow controlling modules with attrsets"
Date: Sun, 03 Aug 2025 21:25:29 +0000
Message-ID: <430429.c3148709036@nixpkgs.nixlore.dev>
In-Reply-To: <430429@nixpkgs.nixlore.dev>
References: <430429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430429#issuecomment-3148709036
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks man! Before I realized the order changed between the screens i was scared of some wonky regression in systemd or the kernel. I spent a few too many hours rebooting than I'd like to admit.

Do you think it makes sense to support attrset config for blacklistedKernelModules like this PR does? I'm really struggling to see the benefits of an attrset in this case.
