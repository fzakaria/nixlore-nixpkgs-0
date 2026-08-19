From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.options: add `mkEnabledOption`
Date: Wed, 19 Aug 2026 08:49:46 +0000
Message-ID: <553735.c5339746474@nixpkgs.nixlore.dev>
In-Reply-To: <553735@nixpkgs.nixlore.dev>
References: <553735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553735#issuecomment-5339746474
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not particularly in favor of this. I think `mkPackageOption` and `mkEnableOption` are valuable but these special option functions should be very few indeed. If I had defined `mkEnableOption` today I would probably have made it have a signature closer to `mkEnableOption = name: { default ? false }: …` but I don't think it is worth changing now.
