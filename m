From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] provide client packages for all mysql-ish database flavours
Date: Thu, 25 Jun 2026 07:33:28 +0000
Message-ID: <535075.c4796918551@nixpkgs.nixlore.dev>
In-Reply-To: <535075@nixpkgs.nixlore.dev>
References: <535075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535075#issuecomment-4796918551
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not have an opinion on the idea of the changes, however the fact that `common` doesn't have `finalAttrs` is easily handled by just making `common` a function that takes in `finalAttrs`. And when you want to use `common` inside mkDerivation, you just do `common finalAttrs`
