From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiotools: init at 2.2.3
Date: Tue, 24 Feb 2026 21:15:06 +0000
Message-ID: <490797.rc2849585360@nixpkgs.nixlore.dev>
In-Reply-To: <490797.patch.66eed0be94e5@nixpkgs.nixlore.dev>
References: <490797@nixpkgs.nixlore.dev> <490797.patch.66eed0be94e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490797#discussion_r2849585360
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiotools/default.nix b/pkgs/development/python-modules/aiotools/default.nix

```suggestion
  meta = {
    changelog = "https://github.com/achimnol/aiotools/blob/${finalAttrs.src.tag}/CHANGES.md";
    description = "Idiomatic asyncio utilities";
```
