From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cdxgen: 13.0.1 -> 13.7.0
Date: Wed, 30 Sep 2026 13:32:33 +0000
Message-ID: <568503.c5912349043@nixpkgs.nixlore.dev>
In-Reply-To: <568503@nixpkgs.nixlore.dev>
References: <568503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568503#issuecomment-5912349043
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually that pr I linked doesn't fix it fully. The hash is still not reproducible across all cpu architectures.

But nothing we can do in this PR. So I suggest holding off merging this pr till the pnpm fix is merged, OR mark cdxgen as broken on darwin and merging this.
