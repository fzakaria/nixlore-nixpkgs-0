From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] flex, flex_2_5_35: enable strictDeps, enable structuredAttrs, modernize
Date: Fri, 14 Aug 2026 20:26:12 +0000
Message-ID: <552007.rc3786951638@nixpkgs.nixlore.dev>
In-Reply-To: <552007.patch.5ace1907b2ba@nixpkgs.nixlore.dev>
References: <552007@nixpkgs.nixlore.dev> <552007.patch.5ace1907b2ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552007#discussion_r3786951638
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/flex/default.nix b/pkgs/development/tools/parsing/flex/default.nix

```suggestion
    substituteInPlace Makefile.in --replace-fail "tests" " "
```
