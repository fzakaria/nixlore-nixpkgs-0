From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: Support setting custom media sub directories
Date: Tue, 06 Jan 2026 22:14:59 +0000
Message-ID: <477135.r3632707553@nixpkgs.nixlore.dev>
In-Reply-To: <477135@nixpkgs.nixlore.dev>
References: <477135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477135#pullrequestreview-3632707553
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Those `systemd.tmpfiles.settings` can easily be added manually if needed. I don't see why the NixOS module needs to provide support for this.
Also, the commit message should refer to the module and not the package.
