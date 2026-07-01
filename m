From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbsigntool: make unused-but-set-variable non-fatal for gcc 16
Date: Wed, 01 Jul 2026 15:14:42 +0000
Message-ID: <537411.c4856795209@nixpkgs.nixlore.dev>
In-Reply-To: <537411@nixpkgs.nixlore.dev>
References: <537411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537411#issuecomment-4856795209
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems like, both in those logs and locally, that fails because `gnu-efi` is already broken in `pkgsLLVM`. unless you're seeing something different, i think that's a preexisting failure unrelated to this pr.
