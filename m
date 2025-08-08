From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: let networkd handle privacy extensions
Date: Fri, 08 Aug 2025 17:19:45 +0000
Message-ID: <431967.r3101665269@nixpkgs.nixlore.dev>
In-Reply-To: <431967@nixpkgs.nixlore.dev>
References: <431967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431967#pullrequestreview-3101665269
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should set a default for `systemd.network.config.networkConfig.IPv6PrivacyExtensions` rather than adding a separate `.network`, but otherwise seems like a good idea. Scripted networking delenda est.
