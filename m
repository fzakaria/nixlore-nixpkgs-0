From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.picom: use libconfig to generate the config
Date: Wed, 28 Jan 2026 12:30:43 +0000
Message-ID: <480156.c3811044419@nixpkgs.nixlore.dev>
In-Reply-To: <480156@nixpkgs.nixlore.dev>
References: <480156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480156#issuecomment-3811044419
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ops, I had missed this: we need to use `format.lib.mkList/mkArray` accordingly on list values in `picom.settings`.
I will revert this for now.
