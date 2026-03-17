From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: enable by default
Date: Tue, 17 Mar 2026 20:46:02 +0000
Message-ID: <477049.r3963674270@nixpkgs.nixlore.dev>
In-Reply-To: <477049@nixpkgs.nixlore.dev>
References: <477049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477049#pullrequestreview-3963674270
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's a great idea to have your firewall defaults depend on the kernel version.

If there's no good reason left to stay with iptables as a default, we should rather change the default unconditionally IMO.

In any case, a release notes entry should be added.
