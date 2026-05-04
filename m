From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/*: remove unused let bindings
Date: Mon, 04 May 2026 05:18:13 +0000
Message-ID: <515686.r4217571066@nixpkgs.nixlore.dev>
In-Reply-To: <515686@nixpkgs.nixlore.dev>
References: <515686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515686#pullrequestreview-4217571066
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me, I've reviewed all files and can confirm that deadnix is correct here.

The only concern I can think of is in `nixos/modules/services/networking/cloudflare-ddns.nix`, as those functions may be needed in the future, and I would like the maintainers of that file and/or package to acknowledge that removal.

Reviewed-by: SigmaSquadron <SigmaSquadron@users.noreply.github.com>
