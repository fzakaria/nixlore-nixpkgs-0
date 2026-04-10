From: "kajusnau" <kajusnau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/i18n: allow imperative locale management via localectl
Date: Fri, 10 Apr 2026 06:52:54 +0000
Message-ID: <502971.c4221769348@nixpkgs.nixlore.dev>
In-Reply-To: <502971@nixpkgs.nixlore.dev>
References: <502971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502971#issuecomment-4221769348
X-GitHub-Login: kajusnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This conflicts with the removal of the patch you're changing in #488508.
> 
> Additionally, this doesn't conform to the patch policy formulated in that PR.

Thanks for the update

The changes to the patch can be removed from this PR once #488508 is merged, as the changes made in `nixos/modules/system/boot/systemd.nix` in this PR should be enough to enable imperative changes.

I will move this PR to draft until #488508 is merged
