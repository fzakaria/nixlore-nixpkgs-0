From: "brianmcgee" <brianmcgee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwinfo: 23.5 -> 25.0
Date: Thu, 23 Oct 2025 11:10:53 +0000
Message-ID: <454283.c3436367931@nixpkgs.nixlore.dev>
In-Reply-To: <454283@nixpkgs.nixlore.dev>
References: <454283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454283#issuecomment-3436367931
X-GitHub-Login: brianmcgee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bobvanderlinden I don't think everything we need was merged upstream.  

It's not clear to me why the override was removed, or nixos-facter would be failing to build with hwinfo being updated (we currently don't rely on it directly).

I've created this issue to have a look at the latest state of upstream https://github.com/nix-community/nixos-facter/issues/218
