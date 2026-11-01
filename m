From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: XDG Base Directory Specification environment variables
Date: Sun, 01 Nov 2026 18:53:28 +0000
Message-ID: <432111.r5729724947@nixpkgs.nixlore.dev>
In-Reply-To: <432111@nixpkgs.nixlore.dev>
References: <432111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432111#pullrequestreview-5729724947
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I have given this some thought, and given this is now `false` by default, I would say this is quite uncontroversial now.

Home manager provides a similar module, also defaulting to disabled: https://github.com/nix-community/home-manager/blob/095fef2f265c3c0da4fe315efba8f8a04495ab34/modules/misc/xdg/default.nix#L161-L181

I don't see why NixOS itself couldn't offer the same thing here, so I will approve this.

However, given the past discussion of this PR, I want to hear from @cafkafk and/or @SuperSandro2000 before considering merging.

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
