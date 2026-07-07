From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/netbox: uplift
Date: Tue, 07 Jul 2026 15:58:03 +0000
Message-ID: <531455.c4905758705@nixpkgs.nixlore.dev>
In-Reply-To: <531455@nixpkgs.nixlore.dev>
References: <531455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531455#issuecomment-4905758705
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this running in prod at work now. That's how I noticed a small issue in `netbox-manage` with environment files, that I fixed in the last push.

That being said, everything runs very smooth. I migrated an existing docker setup and upgraded via `netbox_4_4` to `netbox_4_5`.
