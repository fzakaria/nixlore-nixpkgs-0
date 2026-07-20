From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vegafusion: patch failing tests
Date: Mon, 20 Jul 2026 23:33:56 +0000
Message-ID: <543893.rc3618233845@nixpkgs.nixlore.dev>
In-Reply-To: <543893.patch.744520cec72f@nixpkgs.nixlore.dev>
References: <543893@nixpkgs.nixlore.dev> <543893.patch.744520cec72f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543893#discussion_r3618233845
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vegafusion/default.nix b/pkgs/development/python-modules/vegafusion/default.nix

Per [`pkgs/README.md`](https://github.com/NixOS/nixpkgs/blob/928e9dcf55161a4ce1165d80e314f0e951a5c2a1/pkgs/README.md?plain=1#L644), this should be downloaded.

```suggestion
    # https://github.com/vega/vegafusion/pull/592
    ./fix-test_transformer.patch
```
