From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.junit2html: 30.1.3 -> 31.1.3
Date: Mon, 08 Jun 2026 23:04:08 +0000
Message-ID: <520694.rc3376839728@nixpkgs.nixlore.dev>
In-Reply-To: <520694.patch.b8b3c3ad1830@nixpkgs.nixlore.dev>
References: <520694@nixpkgs.nixlore.dev> <520694.patch.b8b3c3ad1830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520694#discussion_r3376839728
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/junit2html/default.nix b/pkgs/development/python-modules/junit2html/default.nix

```suggestion
    changelog = "https://gitlab.com/inorton/junit2html/-/releases/${src.tag}";
```
is more reliable
