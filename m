From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/guix: refactor substituters options
Date: Mon, 25 May 2026 09:20:58 +0000
Message-ID: <492722.r4355311831@nixpkgs.nixlore.dev>
In-Reply-To: <492722@nixpkgs.nixlore.dev>
References: <492722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492722#pullrequestreview-4355311831
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks good.

Only two comments are blocking:
- `services.guix.authorizedKeys` -> `services.guix.substituters.authorizedKeys`
- berlin deprecation link
