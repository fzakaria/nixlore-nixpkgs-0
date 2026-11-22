From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nat: don't put ifname wildcards in nftables sets
Date: Sun, 22 Nov 2026 05:09:46 +0000
Message-ID: <565287.c7074591313@nixpkgs.nixlore.dev>
In-Reply-To: <565287@nixpkgs.nixlore.dev>
References: <565287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565287#issuecomment-7074591313
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is fine, but you should squash the changes in the module into one commit instead of the current two. Keep the test changes in their own commit, as it is today.
