From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/scx-loader: fix failure to run when `/etc` is immutable
Date: Sun, 14 Jun 2026 16:39:45 +0000
Message-ID: <531710.c4702384819@nixpkgs.nixlore.dev>
In-Reply-To: <531710@nixpkgs.nixlore.dev>
References: <531710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531710#issuecomment-4702384819
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this, and I don't think the system's /etc directory has any effect on the service's temporary /etc filesystem. It's normal not to see configuration files under the system's /etc directory. You should run `scxctl get` to check whether the configuration is in effect.
