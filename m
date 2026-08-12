From: "brett" <brett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nmtrust: 0.1.1 -> 0.2.0
Date: Wed, 12 Aug 2026 20:31:26 +0000
Message-ID: <551739.rc3770103039@nixpkgs.nixlore.dev>
In-Reply-To: <551739.rc3769006634@nixpkgs.nixlore.dev>
References: <551739@nixpkgs.nixlore.dev> <551739.rc3769006634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551739#discussion_r3770103039
X-GitHub-Login: brett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nmtrust.nix b/nixos/modules/services/networking/nmtrust.nix

@isabelroses:

For clarity:  in order to port nmtrust (which I have used for ~10y)  from arch to NixOS ahead of switching , I had to change how it works entirely -- it ended up necessitating a complete rewrite.  Having lived with the initial port for a number of months now, this update fixes a number of bugs and accommodates VPN/Tailscale type configurations better and more safely.

Please let me know if there's anything else needed, and thank you again for your time in reviewing this.
