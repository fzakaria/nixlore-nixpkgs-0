From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/headscale: fix service not starting due to missing nameservers
Date: Fri, 23 Jan 2026 16:18:42 +0000
Message-ID: <477843.rc2721897776@nixpkgs.nixlore.dev>
In-Reply-To: <477843.rc2669825013@nixpkgs.nixlore.dev>
References: <477843@nixpkgs.nixlore.dev> <477843.rc2669825013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477843#discussion_r2721897776
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix

> user-provided nameservers would only be appended to the list.

I don't think that's true because the default has a lower priority.
