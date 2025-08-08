From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: let networkd handle privacy extensions
Date: Fri, 08 Aug 2025 20:03:38 +0000
Message-ID: <431967.r3102028252@nixpkgs.nixlore.dev>
In-Reply-To: <431967@nixpkgs.nixlore.dev>
References: <431967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431967#pullrequestreview-3102028252
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you update the `defaultText` of `systemd.network.config.networkConfig` as appropriate, and probably move the default into the relevant module? (You can use networkd without `networking.useNetworkd`, and this default would still apply there, so it probably doesn’t belong in this file.)
