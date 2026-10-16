From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python3Packages.beets: fix build with structuredAttrs
Date: Fri, 16 Oct 2026 15:32:31 +0000
Message-ID: <574819.c6218913887@nixpkgs.nixlore.dev>
In-Reply-To: <574819@nixpkgs.nixlore.dev>
References: <574819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574819#issuecomment-6218913887
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a shame that we can't write
```nix
[
  "--set" "FOO" "bar"
]
```
