From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/network-interfaces: IP types for interfaces, gateways, and routes
Date: Thu, 18 Sep 2025 07:59:55 +0000
Message-ID: <440943.c3305973900@nixpkgs.nixlore.dev>
In-Reply-To: <440943@nixpkgs.nixlore.dev>
References: <440943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440943#issuecomment-3305973900
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recall `builtins.match` having issues with stack overflows in some cases. While the original issue is closed (https://github.com/NixOS/nix/issues/2147) people not only report this to still be an issue, but the fix got also reverted.

Also, I'm pretty sure I had a `builtins.match` failing only no Darwin a few weeks ago.

Was this tested against older (yet still supported by nixpkgs) versions and on different platforms?
