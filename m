From: "aorith" <aorith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Split silverbullet
Date: Wed, 22 Apr 2026 16:14:48 +0000
Message-ID: <511573.c4297936762@nixpkgs.nixlore.dev>
In-Reply-To: <511573@nixpkgs.nixlore.dev>
References: <511573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511573#issuecomment-4297936762
X-GitHub-Login: aorith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @bobvanderlinden, personally I agree with @donovanglover in that having `silverbullet` for the "main" app/server and `silverbullet-cli` for the new CLI is already fine.

That said, upstream has recently moved away from a Deno2 setup to a mix of Node and Go, that should make nixos packaging from sources easier, that is if they do not change it again in the coming months :D
