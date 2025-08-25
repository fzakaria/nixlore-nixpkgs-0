From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-containers: actually eliminate costs if no containers are used
Date: Mon, 25 Aug 2025 18:53:21 +0000
Message-ID: <427001.r3152651960@nixpkgs.nixlore.dev>
In-Reply-To: <427001@nixpkgs.nixlore.dev>
References: <427001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427001#pullrequestreview-3152651960
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Huh, I could swear we have other release notes linking to the options. But this is fine, thank you!

Could you make a post in the [breaking changes announcement thread](https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574) to let unstable users know they need to turn on `boot.enableContainers` if they use the `nixos-container` tool for imperative container management?

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
