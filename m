From: "karlbeecken" <karlbeecken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/esphome: convert to new device builder
Date: Thu, 20 Aug 2026 20:05:13 +0000
Message-ID: <550245.c5361061560@nixpkgs.nixlore.dev>
In-Reply-To: <550245@nixpkgs.nixlore.dev>
References: <550245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550245#issuecomment-5361061560
X-GitHub-Login: karlbeecken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bikeshedding around option names. For example, our HTTP host option is called `address` so I called the remote build equivalent `remoteBuildAddress` as well for consistency, even though the device builder CLI calls it `host` in both cases

I think this is a bit confusing, we may keep the already existing `address` option, but for the new option I would consider a better name from the start? At least make it clear that these are bind host options. Otherwise, one (me) might easily confuse them with options to configure a target builder for the current instance
