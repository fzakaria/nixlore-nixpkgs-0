From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lux-cli: 0.32.0 -> 0.33.3
Date: Thu, 02 Jul 2026 16:42:38 +0000
Message-ID: <535002.c4868118663@nixpkgs.nixlore.dev>
In-Reply-To: <535002@nixpkgs.nixlore.dev>
References: <535002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535002#issuecomment-4868118663
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > latest version seem to build failure for me:
> 
> Can reproduce on x86_64-linux. Looking into it... Not sure why it's failing all of a sudden (this never used to be an issue). It seems like it can't find the test resources.
> 
>     * [test: use `CARGO_MANIFEST_DIR` to discover resources lumen-oss/lux#1646](https://github.com/lumen-oss/lux/pull/1646)

https://github.com/NixOS/nixpkgs/pull/537871
