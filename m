From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.certmgr.{command,systemd}: fix tests
Date: Thu, 21 Aug 2025 18:06:23 +0000
Message-ID: <435141.c3211597129@nixpkgs.nixlore.dev>
In-Reply-To: <435141@nixpkgs.nixlore.dev>
References: <435141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435141#issuecomment-3211597129
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I must say I barely remember how this stuff ties together. I'm mostly baffled by the extra config -- is it that any config at all loses the defaults, and therefore you need to set everything?

The StateDir shenanigans are probably fine considering it's just a test but I guess one could have considered overriding the preStart of cfssl itself. I'm not even sure if I think that's really any better, but maybe fewer moving parts to synchronize.
